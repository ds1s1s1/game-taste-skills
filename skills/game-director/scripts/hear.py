"""Measures the mix of a filmed playtest: too loud, too quiet, never resting, hits that drown."""
import math, re, struct, sys
from array import array

STEP = 0.05  # seconds in one reading


def read_sound(path):
    """Mono samples from -1 to 1 and their rate, out of the AVI that Godot's movie writer makes."""
    raw = path.read_bytes()
    rate, channels = 48000, 2
    head = raw.find(b"auds")
    if head > 0 and (form := raw.find(b"strf", head)) > 0:
        channels, rate = struct.unpack_from("<HI", raw, form + 10)
    parts, at = [], raw.find(b"movi") + 4
    while at + 8 <= len(raw):
        kind, size = raw[at:at + 4], struct.unpack_from("<I", raw, at + 4)[0]
        if not re.match(rb"\d\d(wb|db|dc)", kind):
            break
        if kind.endswith(b"wb"):
            parts.append(raw[at + 8:at + 8 + size])
        at += 8 + size + (size & 1)
    data = array("h")
    whole = b"".join(parts)
    data.frombytes(whole[:len(whole) // 2 * 2])
    if sys.byteorder == "big":
        data.byteswap()
    return data, rate, channels


def db(value):
    return 20 * math.log10(max(value, 1e-6))


def measure(path, hits, length):
    """Returns findings (weight, title, evidence) and facts. `hits` are times in the playtest's clock."""
    data, rate, channels = read_sound(path)
    step = int(rate * STEP) * channels
    if len(data) < step * 20:
        return [], ["The film has no sound track to measure"]
    level, hot = [], 0
    for i in range(0, len(data) - step, step):
        part = data[i:i + step]
        peak = max(max(part), -min(part))
        hot += peak >= 32700
        level.append(db(math.sqrt(sum(v * v for v in part[::3]) / len(part[::3])) / 32768))
    heard = sorted(v for v in level if v > -55)
    found, facts = [], []
    if not heard:
        return [(3, "The film is silent", "nothing in the mix rises above -55 dB")], facts
    typical, silent = heard[len(heard) // 2], 1 - len(heard) / len(level)
    facts.append(f"Mix: typical loudness {typical:.0f} dB, loudest moment {heard[-1]:.0f} dB, silent for {silent:.0%} of the run")
    if hot / len(level) > 0.005:
        found.append((2, "The sound distorts", f"the mix hits the ceiling in {hot * STEP:.1f} s of the run. Lower the loudest sounds or put a limiter on the master bus"))
    if typical < -38:
        found.append((2, "The mix is too quiet", f"typical loudness {typical:.0f} dB; most games sit between -30 and -18"))
    seconds = [max(level[i:i + 20]) for i in range(0, len(level) - 20, 20)]
    if len(seconds) > 25:
        order = sorted(seconds)
        if order[int(len(order) * 0.9)] - order[int(len(order) * 0.1)] < 4:
            found.append((1, "The sound never rests", "the loud and the quiet seconds differ by less than 4 dB; nothing can feel big"))
    shift = max(0.0, len(level) * STEP - length)
    rises = []
    for t in hits:
        i = int((t + shift) / STEP)
        before, after = level[max(0, i - 10):max(1, i - 1)], level[i:i + 4]
        if before and after:
            rises.append(max(after) - sorted(before)[len(before) // 2])
    if len(rises) >= 3:
        rise = sorted(rises)[len(rises) // 2]
        facts.append(f"A hit rises above the sound before it by {rise:.0f} dB")
        if rise < 3:
            found.append((2, "Hits drown in the mix", f"a typical hit is only {rise:.0f} dB louder than the half second before it. Make it louder, or duck the music under it"))
    return found, facts
