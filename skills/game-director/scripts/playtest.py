#!/usr/bin/env python3
"""Plays a Godot 4 project without changing its files (Godot may add .import and .uid files, as the editor does), then says what the player saw, heard and waited for.

  python playtest.py <project> [--bot mash|idle|path/to/bot.gd] [--seconds 60] [--length 240] [--scene res://x.tscn]
                     [--seed 1] [--runs 3] [--size 1280x720] [--language en] [--film] [--realtime] [--keep-save] [--godot path/to/godot] [--out folder]

Writes <project>/.taste/<bot>/: sheet.png (look at this first), report.md, data.json, shots/, game.log
The sheet of the run before stays as before.png, the very first one as first.png.
--runs 3 plays seeds 1, 2 and 3 side by side and says how each one ended
--film adds film.mp4 with sound (film.avi when ffmpeg is missing) and measures how loud the mix is. It takes about four times as long.
Needs Python 3.9+ and Godot 4.4 or later. The game runs unseen and silent, faster than real time.
On Linux that needs xvfb. On macOS nothing can hide the window: add --show, and leave the mouse alone while it plays.
"""
import argparse, json, os, re, shutil, statistics, subprocess, sys
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import hear, quiet

MOVE = re.compile(r"left|right|up|down|forward|back|north|south|east|west|move|walk|look|sprint|run", re.I)
LOUD = {"sound", "particles", "camera", "slow", "spawn", "text", "scene", "pause", "unpause"}
PROMPT = re.compile(r"\s*(\[.{1,12}\]|press |hold |[A-Z]\s*[:-] )", re.I)
TALK = re.compile(r"accept|interact|confirm|talk|next|use|click|select|skip|continue|read|advance|ui_", re.I)


def find_godot(given):
    for g in (given, os.environ.get("GODOT"), "godot", "godot4", "Godot_v4"):
        found = g and shutil.which(g)
        if found:
            return found
    sys.exit("Godot was not found. Pass --godot <path> or set the GODOT environment variable.")


def share(part, whole):
    return round(100 * part / whole) if whole else 0


def count(things, one, many):
    return f"{len(things)} {one if len(things) == 1 else many}"


def spans(times, start, end):
    """The gaps between events, longest first, as (length, from)."""
    points = [start, *sorted(times), end]
    return sorted(((round(b - a, 1), round(a, 1)) for a, b in zip(points, points[1:])), reverse=True)


def analyse(d, log):
    """Returns the findings as (weight 1 to 3, title, evidence) and the plain numbers."""
    found, facts = [], []
    add = lambda weight, title, proof: found.append((weight, title, proof))
    ev, end = d["events"], max(d["seconds"], 0.1)
    by = defaultdict(list)
    for e in ev:
        by[e["k"]].append(e)

    # it has to run
    errors = Counter(re.sub(r"\s+", " ", m).strip()[:160] for m in re.findall(r"^(?:SCRIPT ERROR|ERROR|USER ERROR|Parse Error)[^\n]*", log, re.M)
                     if not re.search(r"leaked at exit|still in use at exit|RID allocations|ObjectDB instances", m))
    if errors:
        add(3, f"{sum(errors.values())} errors while playing", "; ".join(f"{n}x {m}" for m, n in errors.most_common(4)))
    wins, fails = [m for m in d["marks"] if m["k"] == "win"], [m for m in d["marks"] if m["k"] == "fail"]
    for m in fails:
        add(3, "The bot could not go on", f"{m['t']} s: {m['w']}")
    if d["own_bot"] and not wins and not fails:
        last = max([e["t"] for e in ev if e["k"] in {"text", "scene", "damage", "sound"}] or [0])
        add(3, "The bot never reached its end", f"stopped by the {d['ended']} at {end:.0f} s; the last thing that happened in the game was at {last:.0f} s")
    facts.append(f"Ended: {d['ended']} at {end:.0f} s" + (f", bot reported: {wins[0]['w']}" if wins else ""))

    # the answer to a button
    dead, quiet_keys = [], []
    per = defaultdict(list)
    for p in d["presses"]:
        per[p["a"]].append({e["k"] for e in ev if -0.001 <= e["t"] - p["t"] <= 0.2 and e["k"] in LOUD})
    for action, answers in per.items():
        if len(answers) < 3 or MOVE.search(action) or (action.startswith("ui_") and len(answers) < 8):
            continue
        any_, heard = share(sum(bool(a) for a in answers), len(answers)), share(sum("sound" in a for a in answers), len(answers))
        facts.append(f"`{action}`: pressed {len(answers)} times, something answered within 0.2 s {any_}%, a sound {heard}%")
        (dead if any_ < 15 else quiet_keys if heard < 40 else []).append(action)
    if dead:
        add(3, "Buttons that nothing answers", ", ".join(dead) + ". A press the game ignores still needs a small refusal: a dull click, a shake of the prompt")
    if quiet_keys:
        add(2, "Buttons without a sound", ", ".join(quiet_keys))

    # the answer to a hit
    def picture_jumps(at):
        """True when the screen changes clearly more right after `at` than it did just before."""
        before = [s[2] for s in d["strip"] if at - 1 <= s[0] < at] or [0]
        after = [s[2] for s in d["strip"] if at <= s[0] <= at + 0.17] or [0]
        return max(after) > statistics.median(before) * 1.6 + 0.004

    hits = defaultdict(list)
    for h in by["damage"]:
        hits[h["w"]].append({e["k"] for e in ev if -0.03 <= e["t"] - h["t"] <= 0.12} | ({"picture"} if picture_jumps(h["t"]) else set()))
    for who, answers in hits.items():
        n = len(answers)
        parts = {k: share(sum(bool(kinds & a) for a in answers), n) for k, kinds in
                 {"a sound": {"sound"}, "a jolt of the camera": {"camera"}, "a frozen moment": {"slow"}, "a flash or burst": {"particles", "spawn", "picture"}}.items()}
        facts.append(f"Damage to {who} ({n}): " + ", ".join(f"{k} {v}%" for k, v in parts.items()))
        channels = sum(v >= 50 for v in parts.values())
        if n >= 3 and channels < 3:
            add(3 if channels < 2 else 2, f"Hits on {who} land softly", "most hits come without " + ", ".join(k for k, v in parts.items() if v < 50))

    # sound
    names = Counter(e["w"] for e in by["sound"])
    if not by["sound"]:
        add(3, "The game is silent", "no audio player started during the whole run")
    else:
        gap = spans([e["t"] for e in by["sound"]], 0, end)[0]
        facts.append(f"Sounds: {len(by['sound'])} from {len(names)} sources; longest stretch with no new sound {gap[0]} s, from {gap[1]} s")
        if len(names) <= 3 and end > 40:
            add(2, "Few different sounds", f"{len(names)} sources in {end:.0f} s: {', '.join(names)}")

    # rhythm
    beats = [e["t"] for e in ev if e["k"] in {"damage", "text", "scene", "gone", "slow", "camera"}] + [p["t"] for p in d["presses"] if not MOVE.search(p["a"])]
    still = [(g, a) for g, a in spans(beats, 0, end) if g >= 12]
    if still:
        moving = lambda a, g: statistics.fmean([s[2] for s in d["strip"] if a <= s[0] <= a + g] or [0])
        add(2, "Stretches where nothing is asked of the player", "; ".join(f"{g:.0f} s from {a:.0f} s (screen movement {moving(a, g):.1%})" for g, a in still[:4]) + ". Fine if it is a chosen silence, dead air if not")
    if d["strip"]:
        per_ten = [statistics.fmean([s[2] for s in d["strip"] if a <= s[0] < a + 10] or [0]) for a in range(0, max(10, int(end) - 5), 10)]
        if len(per_ten) >= 4 and max(per_ten) > 0:
            facts.append("Movement on screen for each 10 s: " + " ".join(f"{v / max(per_ten):.1f}" for v in per_ten))
            if statistics.pstdev(per_ten) / (statistics.fmean(per_ten) or 1) < 0.18:
                add(1, "Flat rhythm", "every 10 seconds has about the same amount of movement; there is no peak and no rest")

    # text
    # what the player sent away was not too fast. Your own bot may do that with any button, right at that moment
    skips = [p["t"] for p in d["presses"] if TALK.search(p["a"])]
    others = [p["t"] for p in d["presses"] if d["own_bot"] and not re.search("move|left|right|up|down", p["a"])]
    texts = [x for x in d["texts"] if not x["digits"] and len(x["text"].strip()) > 1]
    unique = {x["text"]: x for x in texts}.values()
    if len(unique) < 3:
        facts.append("Almost no text was found in Label, RichTextLabel or Button nodes. If the game draws its words itself, judge their size and contrast on the sheet")
    small = [x for x in unique if x["px"] < 22]
    if small:
        add(3 if min(x["px"] for x in small) < 17 else 2, count(small, "text is", "texts are") + " too small", "height at 1080p: " + "; ".join(f"{x['px']:.0f} px \"{x['text'][:40]}\"" for x in sorted(small, key=lambda x: x["px"])[:5]) + ". Reading text needs 24 or more")
    faint = [x for x in unique if 0 < x["contrast"] < 4.5]
    if faint:
        add(2, count(faint, "text is", "texts are") + " hard to see", "contrast: " + "; ".join(f"{x['contrast']}:1 \"{x['text'][:40]}\"" for x in sorted(faint, key=lambda x: x["contrast"])[:5]) + ". Aim for 4.5:1")
    cut = [x for x in unique if x["cut"]]
    if cut:
        add(3, count(cut, "text is", "texts are") + " cut off", "; ".join(f"\"{x['text'][:50]}\"" for x in cut[:5]))
    blank = [name for name, n in d["blank"].items() if n > 3]
    if blank:
        add(3, "An empty box stands on the screen", ", ".join(blank[:5]) + ": a label without words still draws its plate, and hides what is behind it. Hide the label, not only its text")
    if d["off_screen"]:
        facts.append(f"Texts that were on but never inside the screen: " + "; ".join(f"\"{s[:50]}\"" for s in d["off_screen"][:5]))
    fast, longest = [], {}
    for x in texts:  # a prompt that comes back each time you pass has been read
        if x["text"] not in longest or x["to"] - x["from"] > longest[x["text"]]["to"] - longest[x["text"]]["from"]:
            longest[x["text"]] = x
    for x in longest.values():
        words = len(x["text"].split())
        shown = x["to"] - x["from"]
        if words >= 4 and not PROMPT.match(x["text"]) and x["text"].rstrip()[-1] not in "—–-" and x["type"] != "Button" and x["to"] < end - 0.5 and shown < words * 0.24 + 0.4 and not any(-0.25 <= x["to"] - s <= 0.35 for s in skips) and not any(-0.2 <= x["to"] - s <= 0.05 for s in others):
            fast.append((round(shown, 1), round(words * 0.24 + 0.4, 1), x["text"]))
    if fast:
        add(2, count(fast, "text leaves", "texts leave") + " before anyone can read it", "; ".join(f"{a} s, needs {b} s: \"{c[:50]}\"" for a, b, c in sorted(fast)[:5]))
    words = lambda x: len(x["text"].split())
    opening = sum(words(x) for x in texts if x["from"] < 1.0 and x["type"] != "Button")
    if opening > 30:
        add(2, "It opens with a page of text", f"{opening} words before anything happens. Start in the place, and let the first obstacle teach")
    reading = sum(words(x) for x in unique if x["type"] != "Button")
    person = end * 1.2 + sum(max(0, words(x) * 0.3 + 0.4 - (x["to"] - x["from"])) for x in longest.values() if x["type"] != "Button" and not PROMPT.match(x["text"]))
    if wins:
        facts.append(f"{reading} words on the screen. With time to read, a person needs about {person:.0f} s for what the bot did in {end:.0f} s")
        if d["length"] and person < d["length"] * 0.65:
            add(3, "The game is too short", f"about {person:.0f} s for a person; {d['length']:.0f} s were asked for. A middle is missing: a turn, not more of the same")
        if d["length"] and person > d["length"] * 1.6:
            add(2, "The game is too long", f"about {person:.0f} s for a person; {d['length']:.0f} s were asked for")
    long = [x for x in unique if x["type"] != "Button" and len(x["text"]) > 240]
    if long:
        add(1, count(long, "text is", "texts are") + " longer than 240 characters", "; ".join(f"{len(x['text'])}: \"{x['text'][:40]}...\"" for x in long[:4]))
    if unique and share(sum(x["plain"] for x in unique), len(unique)) >= 60:
        add(2, "The interface uses the engine's default font", f"{share(sum(x['plain'] for x in unique), len(unique))}% of the texts. It is the quickest sign of an unfinished game")

    # picture
    looks = [s["look"] for s in d["shots"] if not s["look"]["paused"]]
    if looks:
        med = lambda key: statistics.median(l[key] for l in looks)
        facts.append(f"Picture (median of {len(looks)} shots): {med('dark'):.0%} near black, {med('flat'):.0%} one flat color, {med('hues'):.0f} hue families, light from {med('p5'):.2f} to {med('p95'):.2f}")
        if med("dark") > 0.8:
            add(2, "Most of the screen is black", f"{med('dark'):.0%} of the picture on a typical shot. Keep an edge that can be read")
        elif med("p95") < 0.3:
            add(3 if med("p95") < 0.2 else 2, "The picture is too dark", f"its brightest parts reach {med('p95'):.2f} (0 to 1); on a normal screen in a lit room that is mud. Night is a bright spot in a dim place, not everything dark: aim for 0.4 where the player looks")
        if med("engine_gray") > 0.3:
            add(3, "The background is the engine's default gray", f"{med('engine_gray'):.0%} of a typical shot")
        elif med("flat") > 0.6 and med("dark") <= 0.8:
            add(2, "One flat color fills the screen", f"{med('flat'):.0%} of a typical shot. The place has no floor, no depth and no light of its own")
        if med("p95") - med("p5") < 0.18:
            add(2, "No light and dark", f"the middle 90% of the picture sits between {med('p5'):.2f} and {med('p95'):.2f} brightness")
        if med("hues") >= 7:
            add(1, "Too many colors at once", f"{med('hues'):.0f} of 12 hue families share a typical shot; nothing owns a color")
        things = [l["things"] for l in looks if "things" in l]
        if things and statistics.median(things) < 5:
            add(2, "The place is bare", f"{statistics.median(things):.0f} of the kit's things stand in a typical picture. A place somebody uses shows 8 or more at once, in groups: what the work needs, what the people left, what the years did. Make the room smaller or fill it, and leave the way of the player free")
        hero, tall = [l["hero"] for l in looks if "hero" in l], [l["hero_size"] for l in looks if "hero_size" in l]
        if len(tall) >= 3:
            size, seen = statistics.median(tall), statistics.median(hero)
            facts.append(f"The player: {size:.0%} of the height of the screen, stands out from what is behind by {seen:.2f} (0 to 1)")
            if size < 0.065:
                add(3 if size < 0.05 else 2, "The player is a dot", f"{size:.1%} of the height of the screen. One hero on one screen wants 9 to 20%. Bring the camera in and let the place be larger than the screen, or draw the hero larger")
            plain, box, wide = (statistics.median(l[k] for l in looks if k in l) for k in ("hero_plain", "hero_box", "hero_wide"))
            if box > 0.88 or plain > 0.85 and 0.8 < wide < 1.25:  # a box or a capsule; a circle or a diamond. A person in a robe is as smooth, but taller than wide
                add(3, "The player is a plain shape", "a circle, a box or a diamond is a placeholder that stands where a character should be, and probably the others are the same. In 2D: `Figure.make({...})` from the kit as a child, one build and head for each kind. Defend it only if the whole game is made of such shapes on purpose")
            if seen < 0.2:
                add(3 if seen < 0.12 else 2, "The player gets lost in the picture", f"it differs from what is behind it by {seen:.2f}; 0.2 or more reads at a glance")
        elif len(hero) >= 3:
            add(3, "The player cannot be seen", "taking it out changes nothing the eye would catch")
        foe = [l["foe"] for l in looks if "foe" in l]
        if len(foe) >= 3:
            facts.append(f"The nearest enemy stands out from what is behind by {statistics.median(foe):.2f} (0 to 1)")
            if statistics.median(foe) < 0.2:
                add(3 if statistics.median(foe) < 0.12 else 2, "The enemies are hard to see", f"the nearest one differs from what is behind it by {statistics.median(foe):.2f}. In a fight they are as readable as the hero. One that hides still gives itself away: eyes, an edge of light, a sound")
        grids = [l["grid"] for l in looks]
        if len(grids) >= 6 and end >= 40:
            change = max(statistics.fmean(abs(x - y) for x, y in zip(a, b)) / 255 for a in grids for b in grids)
            facts.append(f"The two most different pictures of the run differ by {change:.0%}")
            if change < 0.06:
                add(2, "Every picture is the same picture", f"no two moments of the run differ by more than {change:.0%}. A new place, another light, a closer camera: the end must not look like the start")

    # the machine
    if d["cpu_ms"]:
        slow = sorted(d["cpu_ms"])[int(len(d["cpu_ms"]) * 0.95)]
        facts.append(f"Script and physics time, slowest 5% of frames: {slow:.1f} ms; nodes {d['nodes_start']} at the start, {d['nodes_peak']} at most")
        if slow > 12:
            add(2, "Too heavy for 60 frames a second", f"scripts and physics take {slow:.1f} ms on this computer")
    if d["nodes_peak"] > 400 and d["nodes_end"] > d["nodes_start"] * 3 + 200:
        add(2, "Nodes pile up", f"{d['nodes_start']} at the start, {d['nodes_end']} at the end")
    if d["mouse_off"] > 0.2:
        facts.append(f"The pointer was not where the bot wanted it in {d['mouse_off']:.0%} of frames; do not trust aiming in this run")
    if not d["has_hp"]:
        facts.append("No health variable was found (hp, health, lives, ...), so hits were not measured")
    unused = [a for a in d["actions"] if a not in per]
    if unused:
        facts.append("Never pressed in this run: " + ", ".join(unused))
    return sorted(found, key=lambda f: -f[0]), facts


def finish_film(film, d):
    """Measures the sound, then makes the film small enough to send to someone."""
    found, facts = hear.measure(film, [e["t"] for e in d["events"] if e["k"] == "damage"], d["seconds"])
    ffmpeg = shutil.which("ffmpeg")
    if ffmpeg:
        small = film.with_suffix(".mp4")
        made = subprocess.run([ffmpeg, "-y", "-v", "error", "-i", film, "-c:v", "libx264", "-preset", "veryfast", "-crf", "21", "-pix_fmt", "yuv420p", "-c:a", "aac", "-movflags", "+faststart", small],
                              stdin=subprocess.DEVNULL, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
        if made.returncode == 0:
            film.unlink()
            film = small
    facts.append(f"Film: {film}")
    return found, facts


def since_last(old, found):
    """What changed since the report that this run replaces."""
    name = lambda title: re.sub(r"[\d.]+ ", "", title).replace("texts are", "text is").replace("texts leave", "text leaves")
    if not old:
        return ""
    before = {name(t): t for t in re.findall(r"^- \[!+\] \*\*(.+?)\*\*", old, re.M)}
    now = {name(t): t for _, t, _ in found}
    parts = [f"{word}: {', '.join(v for k, v in one.items() if k not in other)}" for word, one, other in (("solved", before, now), ("new", now, before)) if set(one) - set(other)]
    return "Since the last run with this bot: " + ("; ".join(parts) or "the same findings")


def pick_shots(shots, most=12):
    """Moments first, then an even spread over the run, back in order of time."""
    apart = []
    for s in shots:  # pictures taken almost together are one picture
        if apart and s["t"] - apart[-1]["t"] < 0.7:
            why = [w for w in (apart[-1]["why"], s["why"]) if w and w != "last frame" and not w.startswith("scene ")]
            s = {**s, "why": why[-1] if why else s["why"] or apart[-1]["why"]}
            apart.pop()
        apart.append(s)
    shots = apart
    named = [s for s in shots if s["why"]]
    seen, keep = Counter(), []
    for s in named:
        kind = s["why"].split()[0] + s["why"][-6:]
        if seen[kind] < 2 and len(keep) < most // 2 + 1:
            keep.append(s)
        seen[kind] += 1
    rest = [s for s in shots if s not in keep]
    need = min(most - len(keep), len(rest))
    keep += [rest[int(i * len(rest) / need)] for i in range(need)]
    return sorted(keep, key=lambda s: s["t"])


def play_many(a, out):
    """The same playtest with several seeds, three at a time."""
    def one(seed):
        folder = out / f"seed_{seed}"
        line = [sys.executable, __file__, a.project, "--bot", a.bot, "--seconds", str(a.seconds), "--length", str(a.length), "--seed", str(seed), "--size", a.size, "--language", a.language, "--out", str(folder)]
        line += [x for x, on in (("--realtime", a.realtime), ("--film", a.film)) if on] + (["--scene", a.scene] if a.scene else []) + (["--godot", a.godot] if a.godot else []) + (["--show"] if a.show else [])
        said = subprocess.run(line, capture_output=True, text=True, encoding="utf-8", stdin=subprocess.DEVNULL, env={**os.environ, "TASTE_IMPORTED": "1"})
        if not (folder / "data.json").exists():
            return False, f"seed {seed}: did not run. {(said.stdout + said.stderr).strip()[-300:]}"
        d = json.loads((folder / "data.json").read_text(encoding="utf-8"))
        end = [m for m in d["marks"] if m["k"] in ("win", "fail")]
        worst = re.findall(r"^- \[!!!\] \*\*(.+?)\*\*", (folder / "report.md").read_text(encoding="utf-8"), re.M)
        return bool(end and end[0]["k"] == "win"), f"seed {seed}: {end[0]['w'] if end else 'stopped by the ' + d['ended']} at {d['seconds']:.0f} s" + (f"; {', '.join(worst)}" if worst else "")

    with ThreadPoolExecutor(3) as pool:
        ends = list(pool.map(one, range(a.seed, a.seed + a.runs)))
    print("\n".join(line for _, line in ends))
    print(f"\n{sum(won for won, _ in ends)} of {a.runs} runs reached the end\nEach run has its own sheet and report in {out}")


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("project")
    p.add_argument("--bot", default="mash")
    p.add_argument("--seconds", type=float, default=60)
    p.add_argument("--length", type=float, default=0, help="how many seconds the game should last for a person; checked when your bot finishes it")
    p.add_argument("--scene", default="")
    p.add_argument("--seed", type=int, default=1)
    p.add_argument("--runs", type=int, default=1, help="play this many seeds and compare how they end")
    p.add_argument("--size", default="1280x720")
    p.add_argument("--shots", type=int, default=16)
    p.add_argument("--film", action="store_true", help="also record a video with sound, and measure the mix")
    p.add_argument("--realtime", action="store_true", help="for games timed by the clock or by the length of a sound")
    p.add_argument("--keep-save", action="store_true", help="go on from the save of the last playtest")
    p.add_argument("--language", default="en", help="the player's system language, whatever this computer speaks; ar and he also mirror the menus")
    p.add_argument("--show", action="store_true", help="agree to a window on the screen where it cannot be hidden: macOS, and Linux without xvfb")
    p.add_argument("--godot")
    p.add_argument("--out", help="a new folder, or one of an earlier playtest")
    a = p.parse_args()
    project = Path(a.project).resolve()
    if not (project / "project.godot").exists():
        sys.exit(f"{project} has no project.godot")
    if not a.scene and "run/main_scene=" not in (project / "project.godot").read_text(encoding="utf-8", errors="replace"):
        sys.exit("The project has no main scene. Name the one to play: --scene res://...")
    if not a.show and not quiet.can_hide():
        sys.exit("Here the game can only play in a window on your screen, and it moves your mouse while it does. "
                 + ("Install xvfb to hide it, or add" if sys.platform.startswith("linux") else "Add") + " --show to go ahead.")
    godot = find_godot(a.godot)
    bot = HERE / f"bot_{a.bot}.gd" if a.bot in ("mash", "idle") else Path(a.bot).resolve()
    if not bot.exists():
        sys.exit(f"No bot at {bot}")
    home = project / ".taste"
    out = Path(a.out).resolve() if a.out else home / bot.stem.removeprefix("bot_")
    if out.exists() and any(out.iterdir()) and not (out / "config.json").exists():
        sys.exit(f"{out} is not empty and holds no earlier playtest. Old files are deleted there, so choose another folder.")
    (out / "shots").mkdir(parents=True, exist_ok=True)
    last = (out / "report.md").read_text(encoding="utf-8") if (out / "report.md").exists() else ""
    if (out / "sheet.png").exists():  # the first sheet stays for good, the last one for one more run
        if not (out / "first.png").exists():
            shutil.copy(out / "sheet.png", out / "first.png")
        (out / "sheet.png").replace(out / "before.png")
    for old in [*(out / "shots").glob("*.jpg"), *(out / n for n in ("data.json", "sheet.png", "report.md", "film.avi", "film.mp4"))]:
        old.unlink(missing_ok=True)
    (home if home.exists() else out).joinpath(".gdignore").touch()
    (out / "project.godot").write_text('config_version=5\n[application]\nconfig/name="sheet"\n', encoding="utf-8")

    if a.bot not in ("mash", "idle"):  # "extends Bot" works on every computer; an absolute path would not
        mine = bot.read_text(encoding="utf-8")
        bot = out / "bot.gd"
        bot.write_text(re.sub(r"^extends Bot\b.*", f'extends "{(HERE / "bot.gd").as_posix()}"', mine, count=1, flags=re.M), encoding="utf-8")

    # its own save folder, so the player's real saves are never touched
    saves = out / "save"
    if saves.exists() and not a.keep_save:
        shutil.rmtree(saves)
    saves.mkdir(exist_ok=True)
    env = {**os.environ, "APPDATA": str(saves), "XDG_DATA_HOME": str(saves), "XDG_CONFIG_HOME": str(saves)}
    if sys.platform == "darwin":
        env["HOME"] = str(saves)
    config = out / "config.json"
    config.write_text(json.dumps({"out": out.as_posix(), "seconds": a.seconds, "seed": a.seed, "scene": a.scene, "bot": bot.as_posix(),
                                  "shots": a.shots, "hidden": sys.platform == "win32"}), encoding="utf-8")

    # new pictures, sounds and class names only exist for the game after an import
    stamp = home / ".imported" if home.exists() else out / ".imported"
    newest = max((f.stat().st_mtime for f in project.rglob("*") if f.is_file() and not {".godot", ".taste", ".git"} & set(f.relative_to(project).parts)), default=0)
    if "TASTE_IMPORTED" not in os.environ and list(project.glob("*.csproj")):
        built = subprocess.run(["dotnet", "build", str(project)], capture_output=True, text=True, encoding="utf-8", errors="replace", stdin=subprocess.DEVNULL) if shutil.which("dotnet") else None
        if built is None or built.returncode:
            sys.exit("The C# code could not be built:\n" + (built.stdout[-1500:] if built else "dotnet was not found"))
    if "TASTE_IMPORTED" not in os.environ and (not (project / ".godot").exists() or not stamp.exists() or stamp.stat().st_mtime < newest):
        with open(out / "import.log", "w", encoding="utf-8") as f:
            quiet.run([godot, "--headless", "--path", str(project), "--import"], 300, f, env)
        stamp.touch()
    if a.runs > 1:
        return play_many(a, out)

    log = out / "game.log"
    with open(log, "w", encoding="utf-8") as f:
        speed = [] if a.realtime else ["--fixed-fps", "60", "--disable-vsync"]
        if a.film:
            speed += ["--write-movie", (out / "film.avi").as_posix()]
        code = quiet.run([godot, "--audio-driver", "Dummy", "--path", str(project), "--resolution", a.size, *speed, "--language", a.language, "-s", (HERE / "probe.gd").as_posix(), "--", config.as_posix()],
                         a.seconds * (15 if a.film else 6) + 180, f, env)
    text = re.sub(r"\x1b\[[0-9;]*m", "", log.read_text(encoding="utf-8", errors="replace"))
    if not (out / "data.json").exists():
        print("\n".join(l for l in text.splitlines() if "ERROR" in l or "error" in l.lower())[:2500] or text[-1500:])
        sys.exit(f"The game did not get through the playtest (exit code {code}{', out of time' if code == 124 else ''}). Full output: {log}")
    d = json.loads((out / "data.json").read_text(encoding="utf-8"))
    d["length"] = a.length
    d["own_bot"] = a.bot not in ("mash", "idle")
    found, facts = analyse(d, text)
    if (out / "film.avi").exists():
        more = finish_film(out / "film.avi", d)
        found, facts = sorted(found + more[0], key=lambda f: -f[0]), facts + more[1]
    change = since_last(last, found)
    d["picks"] = pick_shots(d["shots"])
    (out / "data.json").write_text(json.dumps(d, ensure_ascii=False), encoding="utf-8")
    if d["picks"]:
        with open(out / "sheet.log", "w", encoding="utf-8") as f:
            quiet.run([godot, "--audio-driver", "Dummy", "--path", str(out), "-s", (HERE / "sheet.gd").as_posix(), "--", out.as_posix()], 60, f, env)

    marks = "\n".join(f"- {m['t']} s, {m['k']}: {m['w']}" for m in d["marks"]) or "- none"
    lines = [f"- [{'!' * w}] **{t}**: {proof}" for w, t, proof in found] or ["- nothing the tool can measure"]
    (out / "report.md").write_text(f"# Playtest: {d['name']}\n\nBot `{bot.stem}`, {d['seconds']:.0f} s of play in {d['real_seconds']:.0f} s, seed {a.seed}. Look at `sheet.png` next to this file.\n\n"
                                   f"## Findings\n\n" + "\n".join(lines) + (f"\n\n{change}" if change else "") + "\n\n## Numbers\n\n" + "\n".join(f"- {x}" for x in facts) + f"\n\n## The bot's notes\n\n{marks}\n\n"
                                   "These numbers show what is missing. They cannot say that the game is fun; only a person who plays it can.\n", encoding="utf-8")
    print("\n".join(lines))
    print("\n" + (change + "\n" if change else "") + facts[0])
    print(f"Look at {out / 'sheet.png'}\nAll numbers: {out / 'report.md'}")


if __name__ == "__main__":
    main()
