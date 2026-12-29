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
FAULTS = ["Buttons that nothing answers", "Hits on Dummy land softly", "The game is silent", "text is too small", "text is hard to see", "text is cut off",
          "text leaves before anyone can read it", "engine's default gray", "The player cannot be seen", "default font", "No light and dark", "nothing is asked of the player"]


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
    if "Mix: typical loudness" not in text:
        wrong.append("kit_game: the film has no sound to measure")
    return wrong


def lines(_):
    code, said = tool("read_lines.py", HERE / "kit_game", "--all")
    return [] if code == 0 and "guard.txt" in said else [f"read_lines.py: {code}\n{said[-800:]}"]


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as d, ThreadPoolExecutor(3) as pool:
        wrong = [w for one in pool.map(lambda f: f(Path(d)), (broken, kit, lines)) for w in one]
    print("\n".join(wrong) or "The tools find what they should.")
    sys.exit(bool(wrong))
