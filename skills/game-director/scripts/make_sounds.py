#!/usr/bin/env python3
"""Makes game sounds from code: no downloads, no licences, several variations of each.

  python make_sounds.py <folder> all                    every sound
  python make_sounds.py <folder> hit slash step_tile    only these
  python make_sounds.py <folder> music:night music:hunt loops of music, each about 40 s
  python make_sounds.py list                            what there is

Short sounds come as name_1.wav ... name_4.wav, loops as name.wav (they join without a click).
Needs numpy. Change a recipe below to fit the game: a sound made for this place beats a general one.
"""
import sys, wave
from pathlib import Path
import numpy as np

SR = 44100
rng = np.random.default_rng(7)


# ---- tools ----

def t_(sec):
    return np.arange(int(sec * SR)) / SR


def noise(sec, low=20, high=20000, tilt=0.0):
    """Noise between two frequencies. tilt below 0 makes it darker."""
    n = int(sec * SR)
    f = np.fft.rfftfreq(n, 1 / SR)
    s = np.fft.rfft(rng.standard_normal(n))
    edge = 1 / (1 + (low / np.maximum(f, 1)) ** 6) / (1 + (f / high) ** 6)
    s *= edge * np.maximum(f / 1000, 0.02) ** tilt
    x = np.fft.irfft(s, n)
    return x / (np.abs(x).max() + 1e-9)


def fall(sec, half, attack=0.002):
    """Quick start, then half the loudness every `half` seconds."""
    t = t_(sec)
    return np.minimum(t / attack, 1) * 0.5 ** (t / half)


def ring(sec, base, partials, half, detune=0.004):
    """A struck body. partials: (ratio, loudness, how long it rings compared to `half`)."""
    t = t_(sec)
    x = np.zeros_like(t)
    for ratio, loud, keep in partials:
        f = base * ratio * (1 + rng.uniform(-detune, detune))
        if f < SR / 2.2:
            x += loud * np.sin(2 * np.pi * f * t + rng.uniform(0, 6)) * 0.5 ** (t / (half * keep))
    return x * np.minimum(t / 0.001, 1)


def slide(sec, start, end, curve=3.0, shape=np.sin):
    """A tone that moves from one pitch to another."""
    t = t_(sec)
    f = end + (start - end) * np.exp(-curve * t / sec)
    return shape(2 * np.pi * np.cumsum(f) / SR)


def mix(*parts):
    """parts: (sound, loudness, starts at)"""
    end = max(int(at * SR) + len(x) for x, _, at in parts)
    out = np.zeros(end)
    for x, loud, at in parts:
        i = int(at * SR)
        out[i:i + len(x)] += x * loud
    return out


def cut(x, low=20, high=20000):
    f = np.fft.rfftfreq(len(x), 1 / SR)
    return np.fft.irfft(np.fft.rfft(x) / (1 + (low / np.maximum(f, 1)) ** 4) / (1 + (f / high) ** 4), len(x))


def room(x, size=0.4, wet=0.2, high=5000):
    """The space around a sound. size is how long it takes to die away."""
    tail = noise(size * 1.5, 150, high) * 0.5 ** (t_(size * 1.5) / (size / 5))
    n = len(x) + len(tail)
    y = np.fft.irfft(np.fft.rfft(x, n) * np.fft.rfft(tail, n), n)
    return np.pad(x, (0, len(tail))) + y / (np.abs(y).max() + 1e-9) * np.abs(x).max() * wet


def warm(x, drive=2.0):
    return np.tanh(x * drive) / np.tanh(drive)


def loop(x, join=1.0):
    """Folds the end over the start so that the loop has no seam."""
    n = int(join * SR)
    r = np.linspace(0, np.pi / 2, n)
    y = x[:-n].copy()
    y[:n] = y[:n] * np.sin(r) + x[-n:] * np.cos(r)
    return y


def wobble(sec, speed, depth, smooth=True):
    """A slow random movement around 1, that ends where it began."""
    n = max(3, int(sec * speed))
    p = 1 + rng.uniform(-depth, depth, n)
    p = np.append(p, p[0])
    x = np.linspace(0, n, int(sec * SR), endpoint=False)
    i = x.astype(int)
    f = x - i
    f = f * f * (3 - 2 * f) if smooth else f
    return p[i] * (1 - f) + p[i + 1] * f


def scatter(sec, per_second, make, loud=(0.2, 1.0)):
    """Many small sounds at random moments."""
    out = np.zeros(int(sec * SR))
    for _ in range(int(sec * per_second)):
        x = make() * rng.uniform(*loud) ** 2
        i = rng.integers(0, len(out))
        idx = (np.arange(len(x)) + i) % len(out)
        out[idx] += x
    return out


r = lambda a, b: rng.uniform(a, b)
WOOD = [(1, 1, 1), (2.57, .5, .5), (4.6, .25, .3), (6.9, .12, .2)]
METAL = [(1, .7, 1), (1.51, .6, .9), (2.32, .8, .8), (3.17, .5, .7), (4.63, .45, .5), (6.21, .3, .4), (8.4, .2, .3)]
GLASS = [(1, 1, 1), (2.32, .6, .7), (4.25, .5, .45), (6.63, .3, .3), (9.1, .2, .2)]
CUP = [(1, 1, 1), (1.83, .45, .6), (2.9, .5, .4), (4.4, .25, .3)]

# ---- short sounds ----

SHORT = {
    # a hit has three parts: the crack that is felt, the body that has weight, the dirt that says what was hit
    "hit": lambda: warm(mix((noise(.03, 1500, 9000) * fall(.03, .006), .8, 0), (slide(.16, r(210, 250), 60, 7) * fall(.16, .035), 1, 0), (noise(.12, 200, 2200) * fall(.12, .022), .6, .004)), 2.2),
    "hit_heavy": lambda: warm(mix((noise(.05, 900, 8000) * fall(.05, .01), .9, 0), (slide(.45, r(150, 170), 38, 6) * fall(.45, .09), 1.3, 0), (noise(.4, 80, 1400) * fall(.4, .06), .7, .008), (noise(.5, 2000, 7000) * fall(.5, .07, .02), .12, .03)), 2.6),
    "slash": lambda: mix((cut(noise(.2, 900, 9000), 900) * np.sin(np.pi * np.linspace(0, 1, int(.2 * SR)) ** .6) ** 3 * np.linspace(.5, 1, int(.2 * SR)), 1, 0), (slide(.18, r(900, 1100), 2600, 2) * fall(.18, .04, .05), .06, .02)),
    "swing": lambda: noise(.26, r(220, 300), r(1100, 1500)) * np.sin(np.pi * np.linspace(0, 1, int(.26 * SR)) ** .7) ** 3,
    "parry": lambda: room(mix((ring(1.0, r(1050, 1180), METAL, .13), .8, 0), (noise(.02, 3000, 14000) * fall(.02, .004), 1, 0), (slide(.1, 400, 120, 5) * fall(.1, .02), .6, 0)), .7, .25, 9000),
    "hurt": lambda: warm(mix((slide(.25, r(300, 340), 90, 4) * fall(.25, .05), 1, 0), (noise(.2, 300, 1800) * fall(.2, .04), .8, 0), (noise(.35, 60, 300) * fall(.35, .08), .8, 0)), 3),
    "break": lambda: mix((noise(.05, 700, 8000) * fall(.05, .012), 1, 0), *[(ring(.25, r(300, 1400), WOOD, r(.01, .04)), r(.2, .6), r(0, .22)) for _ in range(9)], (noise(.4, 300, 3000) * fall(.4, .07), .4, .01)),
    "dash": lambda: noise(.28, 500, 6000) * fall(.28, .06, .015) * .8 + slide(.28, 500, 130, 3) * fall(.28, .05) * .25,
    "jump": lambda: mix((slide(.16, r(170, 190), r(340, 380), 2) * fall(.16, .05, .01), .6, 0), (noise(.09, 300, 1800) * fall(.09, .02), .5, 0)),
    "land": lambda: mix((slide(.14, 120, 50, 5) * fall(.14, .03), 1, 0), (noise(.14, 200, 1500) * fall(.14, .025), .6, .003)),
    "shoot": lambda: warm(mix((noise(.03, 1000, 12000) * fall(.03, .006), 1, 0), (slide(.18, r(900, 1000), 110, 9) * fall(.18, .03), .9, 0), (noise(.25, 150, 1600) * fall(.25, .045), .5, .005)), 2.5),
    "explode": lambda: room(warm(mix((noise(.06, 500, 9000) * fall(.06, .012), .9, 0), (slide(1.1, 120, 26, 5) * fall(1.1, .2), 1.4, 0), (noise(1.4, 40, 900, -.5) * fall(1.4, .22), 1, .01), (scatter(1.2, 40, lambda: noise(.03, 1000, 7000) * fall(.03, .006)) * fall(1.2, .3), .3, .1)), 3), 1.0, .2, 2500),
    "step_stone": lambda: mix((noise(.05, 700, 4500) * fall(.05, .009), .8, 0), (slide(.07, r(130, 160), 70, 4) * fall(.07, .014), .7, 0), (noise(.06, 2000, 8000) * fall(.06, .012, .01), .18, r(.03, .05))),
    "step_wood": lambda: mix((ring(.2, r(120, 150), WOOD, .028), 1, 0), (noise(.05, 300, 2500) * fall(.05, .01), .4, 0), (ring(.12, r(200, 260), WOOD, .014), .3, r(.05, .07))),
    "step_tile": lambda: room(mix((noise(.03, 1200, 7000) * fall(.03, .005), .8, 0), (ring(.1, r(480, 560), WOOD, .012), .5, 0), (noise(.04, 1500, 6000) * fall(.04, .008), .3, r(.05, .07))), .6, .22, 6000),
    "step_grass": lambda: mix(*[(noise(.03, r(1200, 3000), 9000) * fall(.03, r(.004, .01), .003), r(.2, .8), r(0, .13)) for _ in range(14)], (noise(.08, 100, 500) * fall(.08, .02, .008), .5, 0)),
    "step_water": lambda: mix((noise(.25, 400, 5000) * fall(.25, .045, .01), .8, 0), *[(slide(.05, r(500, 900), r(1100, 1900), 2) * fall(.05, .012, .004), r(.1, .3), r(.02, .2)) for _ in range(6)]),
    "pickup": lambda: mix((ring(.3, 880 * r(.99, 1.01), CUP, .05), .6, 0), (ring(.4, 1318 * r(.99, 1.01), CUP, .07), .7, .07)),
    "coin": lambda: mix((ring(.5, r(2050, 2150), METAL[:4], .06), .6, 0), (ring(.6, r(2700, 2800), METAL[:4], .09), .7, .06)),
    "reward": lambda: room(mix(*[(ring(.9, f, CUP, .14), .6, i * .09) for i, f in enumerate((523.3, 659.3, 784, 1046.5))]), .8, .25),
    "ui_move": lambda: ring(.05, r(900, 940), WOOD[:2], .007) * .6,
    "ui_ok": lambda: mix((ring(.12, 660, WOOD[:3], .018), .8, 0), (ring(.16, 990, WOOD[:3], .026), .7, .045)),
    "ui_back": lambda: mix((ring(.12, 620, WOOD[:3], .018), .8, 0), (ring(.16, 440, WOOD[:3], .024), .7, .05)),
    "refuse": lambda: mix((ring(.12, r(150, 160), WOOD[:2], .02), 1, 0), (ring(.14, r(135, 145), WOOD[:2], .022), .9, .085)),
    "door": lambda: room(mix((ring(.08, r(700, 800), METAL[:4], .01), .3, 0), (_creak(1.3), 1, .12), (ring(.35, r(85, 100), WOOD, .05), .8, 1.5), (noise(.1, 100, 1500) * fall(.1, .02), .5, 1.5)), .5, .15, 3000),
    "latch": lambda: mix((ring(.08, r(1500, 1700), METAL[:4], .008), .6, 0), (noise(.02, 1500, 9000) * fall(.02, .004), .7, 0), (ring(.12, r(800, 900), METAL[:4], .014), .8, r(.06, .08)), (ring(.1, 180, WOOD, .015), .5, .07)),
    "switch": lambda: mix((noise(.012, 2000, 12000) * fall(.012, .002), 1, 0), (ring(.05, r(1100, 1300), WOOD, .006), .6, 0), (ring(.05, r(700, 800), WOOD, .007), .4, .022)),
    "paper": lambda: mix((noise(.42, 2500, 12000) * np.sin(np.pi * np.linspace(0, 1, int(.42 * SR)) ** .8) ** 2, .16, 0), *[(noise(.02, r(1500, 4000), 12000) * fall(.02, r(.002, .006)), r(.2, 1), r(0, .4)) for _ in range(26)]),
    "stamp": lambda: mix((ring(.2, r(95, 110), WOOD, .03), 1, 0), (noise(.04, 300, 3500) * fall(.04, .008), .7, 0), (noise(.09, 1200, 6000) * fall(.09, .02, .02), .15, .1)),
    "cup": lambda: mix((ring(.5, r(1500, 1700), CUP, .05), .7, 0), (ring(.12, r(240, 280), WOOD, .014), .7, 0)),
    "spoon": lambda: mix(*[(ring(.35, r(2500, 2900), CUP, .04), r(.3, .7), i * r(.16, .2)) for i in range(4)]),
    "pour": lambda: _pour(2.2),
    "drip": lambda: room(mix((slide(.07, r(700, 1000), r(1500, 2100), 2) * fall(.07, .014, .004), 1, 0), (noise(.02, 2000, 7000) * fall(.02, .003), .15, 0)), 1.0, .3, 6000),
    "splash": lambda: room(mix((noise(.9, 350, 6500, -.25) * np.minimum(t_(.9) / .03, 1) * .5 ** (t_(.9) / .16), 1, 0), (slide(.25, 170, 55, 3) * fall(.25, .05, .02), .35, 0), *[(slide(.07, r(350, 800), r(800, 1900), 2) * fall(.07, .015, .006), r(.1, .4), r(.12, 1.1)) for _ in range(28)]), .7, .15),
    "knock": lambda: room(mix(*[(mix((ring(.2, r(170, 185), WOOD, .024), 1, 0), (noise(.02, 500, 3000) * fall(.02, .004), .5, 0)), loud, at) for loud, at in ((.8, 0), (1, .24), (.9, .47))]), .4, .15, 3000),
    "glass": lambda: mix((noise(.03, 2500, 15000) * fall(.03, .006), 1, 0), *[(ring(.5, r(2200, 6500), GLASS, r(.015, .06)), r(.1, .45), r(0, .5) ** 1.6) for _ in range(22)]),
    "bell": lambda: room(ring(3.0, r(520, 530), [(1, 1, 1), (2.0, .6, .8), (2.76, .5, .6), (5.4, .3, .3), (.5, .4, 1.4)], .45), 1.2, .2),
    "shop_bell": lambda: mix(*[(ring(.7, r(2300, 2360), METAL, .07), loud, at) for loud, at in ((1, 0), (.6, .11), (.75, .2), (.4, .33), (.25, .46))]),
    "heart": lambda: mix((slide(.16, 75, 42, 4) * fall(.16, .04, .008), 1, 0), (slide(.2, 62, 38, 4) * fall(.2, .045, .01), .75, .27)),
    "breath": lambda: mix((noise(1.0, 900, 5200, -.2) * np.sin(np.pi * np.linspace(0, 1, int(1.0 * SR)) ** 1.3) ** 2, .45, 0), (noise(1.3, 450, 3000, -.5) * np.sin(np.pi * np.linspace(0, 1, int(1.3 * SR)) ** .55) ** 2 * wobble(1.3, 14, .25), 1, 1.2)),
    "stinger": lambda: room(warm(mix((ring(2.2, r(58, 62), [(1, 1, 1), (1.06, .8, 1), (2.12, .5, .7), (3.3, .4, .5), (4.9, .25, .4)], .35), 1, 0), (noise(1.6, 100, 1200, -.5) * fall(1.6, .22, .01), .5, 0), (ring(1.8, r(930, 990), METAL, .2), .12, 0)), 2), 1.6, .3, 2500),
    "radio": lambda: noise(.5, 700, 3200) * (.35 + .65 * (np.abs(noise(.5, 5, 40)) > .3)) * np.minimum(1, np.minimum(t_(.5) / .01, t_(.5)[::-1] / .03)),
    # one syllable of a mumbled voice; the game sets the pitch for each speaker
    "voice": lambda: _syllable(),
}


def _creak(sec):
    pulses = np.zeros(int(sec * SR))
    at = 0.0
    while at < sec - .01:
        pulses[int(at * SR)] = r(.4, 1)
        at += 1 / (38 + 50 * np.sin(np.pi * at / sec) + r(-9, 9))
    body = ring(.05, 420, [(1, 1, 1), (1.9, .8, .8), (3.1, .6, .6), (4.7, .5, .5)], .008)
    return np.convolve(pulses, body)[:len(pulses)] * np.sin(np.pi * np.linspace(0, 1, len(pulses))) ** .5


def _pour(sec):
    t = t_(sec)
    env = np.minimum(1, np.minimum(t / .12, (sec - t) / .15))
    out = noise(sec, 500, 3500, -.4) * .12 * wobble(sec, 20, .6)
    for _ in range(int(sec * 70)):  # water sounds like many small bubbles, and the cup rings higher as it fills
        at = r(0, sec - .1)
        f = (330 + 650 * at / sec) * r(.7, 1.6)
        x = slide(.08, f, f * r(1.2, 1.7), 2) * fall(.08, r(.01, .022), .004) * r(.15, .7)
        i = int(at * SR)
        out[i:i + len(x)] += x
    return out * env


def _syllable():
    sec, base = r(.07, .1), 150
    t = t_(sec)
    saw = sum(np.sin(2 * np.pi * base * k * t * (1 + r(-.03, .03))) / k for k in range(1, 26))
    f1, f2 = [(700, 1200), (450, 1900), (330, 2300), (500, 900), (350, 800)][rng.integers(5)]
    f = np.fft.rfftfreq(len(saw), 1 / SR)
    shape = sum(a / (1 + ((f - c) / w) ** 2) for c, w, a in ((f1, 90, 1), (f2, 130, .6), (2700, 250, .25)))
    x = np.fft.irfft(np.fft.rfft(saw) * shape, len(saw))
    return x * np.sin(np.pi * np.linspace(0, 1, len(x)) ** .7) ** 1.2


# ---- loops: the bed that a place sounds like when nobody does anything ----

LOOPS = {
    "rain": lambda: loop(noise(21, 700, 9000, -.35) * .5 * wobble(21, .4, .2) + noise(21, 100, 700) * .15 + _pad(scatter(20, 45, lambda: slide(.02, r(900, 2500), r(500, 900), 2) * fall(.02, .004)), 21) * .35),
    "wind": lambda: loop(sum(noise(25, f, f * 1.7) * wobble(25, .35, .9) ** 2 * a for f, a in ((160, 1), (320, .6), (640, .25)))),
    "room": lambda: loop(noise(21, 40, 260, -.6) * wobble(21, .3, .15) + noise(21, 900, 4000) * .03),
    "hum": lambda: loop(_hum(21)),
    "fire": lambda: loop(noise(21, 60, 500, -.4) * .5 * wobble(21, 2, .4) + _pad(scatter(20, 9, _pop), 21)),
    "night": lambda: loop(noise(25, 200, 1200, -.6) * .05 + _crickets(25)),
    "sea": lambda: loop(noise(33, 100, 5000, -.6) * (wobble(33, .13, .75) ** 2 + .15)),
    "city": lambda: loop(noise(25, 40, 500, -.7) * wobble(25, .25, .4) + noise(25, 600, 2500) * .05 * wobble(25, .2, .8)),
    "water": lambda: loop(noise(21, 300, 2500, -.4) * .3 * wobble(21, 1.5, .4) + _pad(scatter(20, 26, lambda: slide(.06, r(350, 900), r(700, 1900), 2) * fall(.06, .014, .006)), 21) * .4),
    "dread": lambda: loop(warm(sum(np.sin(2 * np.pi * f * t_(33) + k) * wobble(33, .2, .6) for k, f in enumerate((41, 43.5, 61.7, 82.9))) * .3 + noise(33, 90, 420, -.4) * .35 * wobble(33, .25, .8), 1.3)),
}


def _pad(x, sec):
    return np.resize(x, int(sec * SR))


def _pop():
    s = r(.006, .03)
    return noise(s, r(500, 1500), 8000) * fall(s, .004)


def _hum(sec):
    t = t_(sec)
    tube = sum(np.sin(2 * np.pi * f * t) * a for f, a in ((100, 1), (200, .5), (300, .28), (400, .2), (600, .1), (1200, .03)))
    return tube * wobble(sec, 7, .08) * .5 + noise(sec, 2000, 7000) * .05


def _crickets(sec):
    out = np.zeros(int(sec * SR))
    for f, gap, loud in ((4100, .62, .5), (4650, .83, .3), (3700, 1.13, .22)):
        chirp = np.concatenate([np.sin(2 * np.pi * f * t_(.022)) * np.hanning(int(.022 * SR)) if i % 2 == 0 else np.zeros(int(.014 * SR)) for i in range(7)])
        at = r(0, gap)
        while at < sec - .3:
            i = int(at * SR)
            out[i:i + len(chirp)] += chirp * loud * r(.6, 1)
            at += gap * r(.92, 1.1)
    return out


# ---- music: chords, bass, a tune that repeats and changes, drums where they belong ----

A = 220.0
note = lambda n: A * 2 ** (n / 12)
SONGS = {
    # tempo, chords as semitones from A, scale for the tune, instruments, how busy the tune is
    "cozy": dict(bpm=78, chords=[(-9, -5, -2, 2), (-12, -8, -5, -1), (-7, -4, 0, 4), (-2, 2, 5, 9)], scale=[0, 3, 5, 7, 10, 12, 15], lead="pluck", drums="soft", busy=.55, swing=.12),
    "night": dict(bpm=66, chords=[(-12, -9, -5, 2), (-7, -4, 0, 3), (-4, 0, 3, 7), (-5, -2, 2, 5)], scale=[0, 3, 5, 7, 10, 12], lead="keys", drums="", busy=.35, swing=.05),
    "wander": dict(bpm=84, chords=[(-12, -5, 0, 3), (-4, 0, 3, 8), (-9, -2, 3, 7), (-2, 2, 5, 10)], scale=[0, 2, 3, 7, 8, 12, 14], lead="pluck", drums="", busy=.5, swing=0),
    "hunt": dict(bpm=132, chords=[(-12, -5, 0, 3), (-12, -4, 0, 3), (-14, -7, -2, 2), (-13, -5, -1, 2)], scale=[0, 2, 3, 5, 7, 8, 12], lead="edge", drums="hard", busy=.7, swing=0),
    "boss": dict(bpm=148, chords=[(-12, -5, 0, 1), (-11, -4, 1, 5), (-12, -5, 0, 3), (-14, -6, -2, 1)], scale=[0, 1, 3, 5, 7, 8, 12], lead="edge", drums="hard", busy=.85, swing=0),
    "grief": dict(bpm=54, chords=[(-12, -5, 0, 3), (-4, 0, 3, 7), (-7, -4, 0, 5), (-5, -1, 2, 7)], scale=[0, 2, 3, 7, 8, 12], lead="keys", drums="", busy=.3, swing=0),
    "noir": dict(bpm=92, chords=[(-12, -9, -5, -2), (-7, -3, 0, 3), (-2, 2, 5, 8), (-5, -1, 2, 5)], scale=[0, 3, 5, 6, 7, 10, 12], lead="keys", drums="brush", busy=.45, swing=.3),
}


def _pluck(f, sec):
    """A string: a burst of noise that goes round and round and loses its edge."""
    n = int(SR / f)
    buf = noise(max(n, 64) / SR + .001, 100, 6000)[:n]
    k = np.arange(int(sec * SR))
    out = np.zeros(len(k))
    for lap in range(int(np.ceil(len(k) / n))):
        part = out[lap * n:(lap + 1) * n]
        part[:] = buf[:len(part)]
        buf = (.5 * (buf + np.roll(buf, 1))) * .996
    return cut(out, 80, 5200) * np.minimum(1, (sec - t_(sec)[:len(out)]) / .05)


def _keys(f, sec):
    t = t_(sec)
    x = sum(a * np.sin(2 * np.pi * f * k * t + 1.4 * np.sin(2 * np.pi * f * t) * .5 ** (t / .12)) * .5 ** (t / (h * (440 / f) ** .3)) for k, a, h in ((1, 1, .55), (2, .25, .3), (3, .08, .2)))
    return x * np.minimum(1, t / .004) * np.minimum(1, (sec - t) / .06)


def _edge(f, sec):
    t = t_(sec)
    x = sum(np.sign(np.sin(2 * np.pi * f * d * t)) * .5 for d in (1, 1.006))
    return cut(x, 120, 2600) * fall(sec, .14, .005) * np.minimum(1, (sec - t) / .02)


def _string_pad(notes, sec):
    t = t_(sec)
    x = sum(sum(np.sin(2 * np.pi * note(n) * k * d * t + k * n) / k ** 1.8 for k in (1, 2, 3, 4)) for n in notes for d in (.997, 1.003))
    return x * np.minimum(1, np.minimum(t / .5, (sec - t) / .5)) / 8


def song(name):
    s = SONGS[name]
    beat = 60 / s["bpm"]
    bar = 4 * beat
    bars = max(8, int(round(40 / bar / 4)) * 4)
    total = bars * bar
    tail = 2.0
    out = np.zeros(int((total + tail) * SR) + SR)

    def put(x, at, loud):
        i = int(at * SR)
        out[i:i + len(x)] += x[:len(out) - i] * loud

    lead = {"pluck": _pluck, "keys": _keys, "edge": _edge}[s["lead"]]
    # one phrase of two bars; it comes back, and every second time its end changes
    steps = 16
    motif = [(i, s["scale"][rng.integers(len(s["scale"]))]) for i in range(steps) if (i % 4 == 0 or rng.random() < s["busy"] * .7) and rng.random() < s["busy"] + .2]
    answer = [(i, n if i < steps * .6 else s["scale"][rng.integers(len(s["scale"]))]) for i, n in motif]
    for b in range(bars):
        chord, at = s["chords"][b % 4], b * bar
        put(_string_pad(chord, bar + .5), at, .55 if s["drums"] != "hard" else .35)
        root = note(chord[0] - 12)
        if s["drums"] == "hard":
            for i in range(8):
                put(_edge(root if i % 4 != 3 else root * 1.5, beat * .5), at + i * beat / 2, .5)
        elif s["drums"] == "brush":
            for i, n in enumerate((chord[0], chord[1], chord[2], chord[1] + 1)):
                put(_pluck(note(n - 12), beat * 1.1), at + i * beat, .8)
        else:
            put(_keys(root, bar * .9), at, .5)
        if b % 2 == 0 and not (b % 8 == 6 and s["busy"] < .6):  # sometimes the tune rests
            for i, n in (motif if b % 4 == 0 else answer):
                swing = s["swing"] * beat / 2 if i % 2 else 0
                put(lead(note(n + 12), beat * (1.6 if s["drums"] != "hard" else .7)), at + i * beat / 2 + swing, r(.34, .5))
        if s["drums"]:
            for i in range(8):
                where = at + i * beat / 2 + (s["swing"] * beat / 2 if i % 2 else 0)
                if s["drums"] == "hard":
                    if i in (0, 3, 4) or (b % 4 == 3 and i == 6):
                        put(slide(.22, 140, 42, 8) * fall(.22, .045), where, 1.0)
                    if i in (2, 6):
                        put(noise(.2, 500, 7000) * fall(.2, .032) + slide(.2, 230, 150, 5) * fall(.2, .03) * .7, where, .5)
                    put(noise(.05, 6000, 15000) * fall(.05, .01), where, .16)
                elif s["drums"] == "brush":
                    put(noise(.22, 2500, 9000) * fall(.22, .04, .02), where, .12 if i % 2 else .07)
                else:
                    if i in (0, 5):
                        put(slide(.2, 95, 45, 5) * fall(.2, .05), where, .5)
                    if i in (2, 6):
                        put(noise(.06, 1200, 5000) * fall(.06, .012), where, .14)
                    put(noise(.03, 5000, 11000) * fall(.03, .006), where, .045)
    out = room(out[:int((total + tail) * SR)], 1.1, .16, 4000)
    n = int(total * SR)
    end = out[n:n + int(tail * SR)]
    out = out[:n].copy()
    out[:len(end)] += end  # what still rings at the end sounds over the start
    return warm(out / np.abs(out).max(), 1.3)


# ---- writing ----

def save(path, x, peak, loop_=False):
    x = np.asarray(x, float)
    x = x - x.mean()
    if not loop_:
        x[-min(200, len(x)):] *= np.linspace(1, 0, min(200, len(x)))
    x = x / (np.abs(x).max() + 1e-9) * peak
    with wave.open(str(path), "wb") as f:
        f.setnchannels(1)
        f.setsampwidth(2)
        f.setframerate(SR)
        f.writeframes((x * 32767).astype("<i2").tobytes())


# how loud each sound may be compared to the others, so the mix starts out right
QUIET = {"ui_move": .25, "ui_ok": .35, "ui_back": .35, "refuse": .45, "step_stone": .35, "step_wood": .4, "step_tile": .35, "step_grass": .3, "step_water": .4, "voice": .4, "paper": .45, "breath": .4,
         "swing": .45, "switch": .5, "cup": .5, "spoon": .4, "drip": .5, "jump": .45, "land": .5, "heart": .8, "hit": .8, "hit_heavy": .95, "explode": .95, "stinger": .9}


def main():
    if len(sys.argv) < 2 or sys.argv[1] in ("-h", "--help") or (len(sys.argv) < 3 and sys.argv[1] != "list"):
        sys.exit(__doc__)
    if sys.argv[1] == "list":
        print("short:", " ".join(SHORT), "\nloops:", " ".join(LOOPS), "\nmusic:", " ".join("music:" + s for s in SONGS))
        return
    folder, want = Path(sys.argv[1]), sys.argv[2:]
    if want == ["all"]:
        want = [*SHORT, *LOOPS, *("music:" + s for s in SONGS)]
    wrong = [w for w in want if w not in SHORT and w not in LOOPS and w.removeprefix("music:") not in SONGS]
    want = [w for w in want if w not in wrong]
    if wrong and not want:
        sys.exit(f"No recipe for: {' '.join(wrong)}. There are: {' '.join([*SHORT, *LOOPS, *('music:' + s for s in SONGS)])}")
    folder.mkdir(parents=True, exist_ok=True)
    for w in want:
        if w in SHORT:
            for i in range(1, 5):
                save(folder / f"{w}_{i}.wav", SHORT[w](), QUIET.get(w, .7))
        elif w in LOOPS:
            save(folder / f"{w}.wav", LOOPS[w](), .4, True)
        else:
            save(folder / f"music_{w[6:]}.wav", song(w[6:]), .55, True)
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    print(f"{len(want)} sounds in {folder}")
    if wrong:
        sys.exit(f"No recipe for: {' '.join(wrong)}. There are: {' '.join([*SHORT, *LOOPS, *('music:' + s for s in SONGS)])}")


if __name__ == "__main__":
    main()
