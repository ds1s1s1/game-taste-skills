#!/usr/bin/env python3
"""Plays two small games with the game-director tools and checks what they report.

  python tests/test_tools.py            needs Godot 4.4+ (GODOT or in the PATH) and numpy; takes a minute or two

broken_game has one of every fault; all of them must be found. kit_game uses the kit; nothing serious may be found.
"""
import re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
SCRIPTS = HERE.parent / "skills" / "game-director" / "scripts"
sys.path.insert(0, str(SCRIPTS))
sys.dont_write_bytecode = True
import add_kit

FAULTS = ["Buttons that nothing answers", "Hits on Dummy land softly", "The game is silent", "text is too small", "text is hard to see", "text is cut off",
          "text leaves before anyone can read it", "engine's default gray", "The player gets lost", "The player is a plain shape", "The place is bare", "The enemies are hard to see", "An empty box stands", "default font", "No light and dark", "nothing is asked of the player"]


def tool(name, *args):
    p = subprocess.run([sys.executable, str(SCRIPTS / name), *map(str, args)], capture_output=True, text=True, encoding="utf-8")
    return p.returncode, p.stdout + p.stderr


def broken(tmp):
    game = tmp / "broken_game"
    shutil.copytree(HERE / "broken_game", game)
    code, said = tool("playtest.py", game, "--bot", game / "bot.gd")
    return [f"broken_game: not found: {f}" for f in FAULTS if f not in said] + ([] if "hit the dummy 12 times" in said else [f"broken_game: the bot did not finish ({code})\n{said[-1500:]}"])


def kit(tmp):
    game = tmp / "kit_game"
    shutil.copytree(HERE / "kit_game", game)
    code, said = tool("add_kit.py", game, "--new", "Kit game", "--font", "narrow", "--sounds", "hit", "rain", "music:night")
    for place in add_kit.places():
        (game / f"place_{place}.gd").write_text(add_kit.example(place), encoding="utf-8")
    if code or "Imported without errors" not in said:
        return [f"add_kit.py: {said[-1500:]}"]
    code, said = tool("playtest.py", game, "--bot", game / "bot.gd", "--film")
    wrong = [f"kit_game: {line}" for line in said.splitlines() if "[!!!]" in line]
    report = game / ".taste" / "bot" / "report.md"
    if "every part was used" not in said or not report.exists():
        return wrong + [f"kit_game: the bot did not finish ({code})\n{said[-1500:]}"]
    text, log = report.read_text(encoding="utf-8"), (game / ".taste" / "bot" / "game.log").read_text(encoding="utf-8", errors="replace")
    if "TALK ENDED AT left" not in log:
        wrong.append("kit_game: the dialogue took a wrong turn")
    hits = re.search(r"Damage to \S+ \(10\): a sound (\d+)%, a jolt of the camera (\d+)%, a frozen moment (\d+)%, a flash or burst (\d+)%", text)
    if not hits or min(map(int, hits.groups())) < 90:
        wrong.append("kit_game: Feel.hit is not answered on every channel: " + "; ".join(re.findall(r"Damage to.*", text)))
    if re.search(r'hard to see.*"Press E"', text):
        wrong.append("kit_game: a clear text in a wide label was called hard to see")
    if "Mix: typical loudness" not in text:
        wrong.append("kit_game: the film has no sound to measure")
    return wrong


def careful(tmp):
    """What belongs to the user stays as it is."""
    game = tmp / "my game \u0644\u0639\u0628\u0629"
    game.mkdir()
    before = 'config_version=5\n\n[autoload]\n\nSound="*res://mine.gd"\n'
    (game / "project.godot").write_text(before, encoding="utf-8")
    (game / "mine.gd").write_text("extends Node\n", encoding="utf-8")
    (game / "other.gd").write_text("class_name Look\nextends Node\n", encoding="utf-8")
    wrong = []
    code, said = tool("playtest.py", game, "--scene", "res://x.tscn", "--out", game)
    if code == 0 or (game / "project.godot").read_text(encoding="utf-8") != before:
        wrong.append(f"playtest.py --out wrote over a project: {said[-500:]}")
    code, said = tool("add_kit.py", game, "--font", "narrow")
    settings = (game / "project.godot").read_text(encoding="utf-8")
    if code or "Sound: the game already" not in said or "Look: the game already" not in said or 'Sound="*res://mine.gd"' not in settings or "Look=" in settings or "Talk=" not in settings:
        wrong.append(f"add_kit.py took a name that was taken: {said[-800:]}")
    theme = game / "kit" / "theme.tres"
    theme.write_text("mine", encoding="utf-8")
    tool("add_kit.py", game, "--font", "round")
    if theme.read_text(encoding="utf-8") != "mine":
        wrong.append("add_kit.py wrote over the theme")
    return wrong


def lines(_):
    code, said = tool("read_lines.py", HERE / "kit_game", "--all")
    return [] if code == 0 and "guard.txt" in said else [f"read_lines.py: {code}\n{said[-800:]}"]


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    d = tempfile.mkdtemp()
    try:
        with ThreadPoolExecutor(4) as pool:
            wrong = [w for one in pool.map(lambda f: f(Path(d)), (broken, kit, careful, lines)) for w in one]
    finally:
        shutil.rmtree(d, ignore_errors=True)
    print("\n".join(wrong) or "The tools find what they should.")
    sys.exit(bool(wrong))
