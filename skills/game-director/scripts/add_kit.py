#!/usr/bin/env python3
"""Adds the kit to a Godot 4 project: places, people, hit feel, sound, dialogue, a pause menu, a font.

  python add_kit.py <folder> --new "Name of the game" --place crypt --font round     starts a project: window, keys and gamepad, a furnished place, kit
  python add_kit.py <project> --font narrow --sounds hit slash parry hurt step_stone rain music:hunt
  python add_kit.py <project> --only feel sound

Places: shop, crypt, pool, office (indoors), street (snow), forest
Fonts: book (story, letters), narrow (action), round (cozy), pixel, typewriter (files, noir), hand (notes), plain (menus, Arabic and Latin)
Sounds: see `python make_sounds.py list`. The interface sounds are always added.
Nothing that is already in the project is overwritten. Run it again to add more. It imports the project when it finds Godot.
"""
import argparse, importlib.util, os, re, shutil, subprocess, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
KIT = HERE.parent / "kit"
PARTS = {"stage": "Stage", "feel": "Feel", "sound": "Sound", "talk": "Talk", "settings": "Settings", "look": "Look"}
ORDER = ["sound", "feel", "stage", "look", "talk", "settings"]  # settings comes last: it writes to the others


KEYS = {"left": 4194319, "up": 4194320, "right": 4194321, "down": 4194322, "space": 32, "shift": 4194325, "enter": 4194309, "escape": 4194305}
ACTIONS = {  # keys, mouse button, gamepad buttons, gamepad axis
    "move_left": (["A", "left"], 0, [13], (0, -1)), "move_right": (["D", "right"], 0, [14], (0, 1)),
    "move_up": (["W", "up"], 0, [11], (1, -1)), "move_down": (["S", "down"], 0, [12], (1, 1)),
    "use": (["E", "space", "enter"], 0, [0], None), "attack": (["J"], 1, [2], None), "dash": (["shift", "K"], 0, [1], None), "pause": (["escape"], 0, [6], None)}


def write(file, text):
    file.write_bytes(text.encode("utf-8"))  # the same line ends on every system


def new_project(folder, name, place):
    """A project that runs: window, input for keyboard and gamepad, a main scene with one figure to walk around."""
    base = '"resource_local_to_scene":false,"resource_name":"","device":-1,'
    held = '"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,'
    lines = []
    for action, (keys, mouse, buttons, axis) in ACTIONS.items():
        ev = [f'Object(InputEventKey,{base}{held}"pressed":false,"keycode":0,"physical_keycode":{KEYS.get(k) or ord(k)},"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)' for k in keys]
        if mouse:
            ev.append(f'Object(InputEventMouseButton,{base}{held}"button_mask":0,"position":Vector2(0, 0),"global_position":Vector2(0, 0),"factor":1.0,"button_index":{mouse},"canceled":false,"pressed":false,"double_click":false,"script":null)')
        ev += [f'Object(InputEventJoypadButton,{base}"button_index":{b},"pressure":0.0,"pressed":false,"script":null)' for b in buttons]
        if axis:
            ev.append(f'Object(InputEventJoypadMotion,{base}"axis":{axis[0]},"axis_value":{axis[1]}.0,"script":null)')
        lines.append(f'{action}={{\n"deadzone": 0.4,\n"events": [{", ".join(ev)}]\n}}')
    folder.mkdir(parents=True, exist_ok=True)
    title = name.replace('"', "'")
    write(folder / "project.godot", f'''config_version=5

[application]

config/name="{title}"
run/main_scene="res://main.tscn"
boot_splash/bg_color=Color(0.05, 0.05, 0.07, 1)
boot_splash/show_image=false

[display]

window/size/viewport_width=1280
window/size/viewport_height=720
window/stretch/mode="canvas_items"
window/stretch/aspect="expand"

[input]

''' + "\n".join(lines) + '''

[rendering]

renderer/rendering_method="gl_compatibility"
textures/canvas_textures/default_texture_filter=1
environment/defaults/default_clear_color=Color(0.05, 0.05, 0.07, 1)
''')
    if not (folder / "main.tscn").exists():
        write(folder / "main.tscn", '[gd_scene load_steps=2 format=3]\n\n[ext_resource type="Script" path="res://main.gd" id="1"]\n\n[node name="Main" type="Node2D"]\nscript = ExtResource("1")\n')
        if not (folder / "main.gd").exists():
            write(folder / "main.gd", example(place))


def places():
    """name -> its code, from kit/places.gd"""
    return dict(re.findall(r"^func place_(\w+)(.*?)(?=^func |\Z)", (KIT / "places.gd").read_text(encoding="utf-8"), re.M | re.S))


def example(place):
    return (KIT / "main_example.gd").read_text(encoding="utf-8") + "\n\nfunc build_place" + places()[place].rstrip() + "\n"


def taken_names(project, text):
    """Names the game already uses for a class or an autoload of its own. Godot refuses the second one of a name."""
    section = re.search(r"^\[autoload\]\n(.*?)(?=^\[|\Z)", text, re.M | re.S)
    names = {n for n, path in re.findall(r'^(\w+)="\*?([^"]*)"', section[1] if section else "", re.M) if not path.startswith("res://kit/")}
    for f in project.rglob("*.gd"):
        if not {".godot", ".taste", "kit"} & set(f.relative_to(project).parts[:-1]):
            names.update(re.findall(r"^class_name\s+(\w+)", f.read_text(encoding="utf-8", errors="replace"), re.M))
    return names


def import_project(project, godot):
    """Twice: the theme needs the font that the first import makes."""
    godot = next((g for g in map(lambda g: g and shutil.which(g), (godot, os.environ.get("GODOT"), "godot", "godot4")) if g), None)
    if not godot:
        return "Not imported: Godot was not found. Set GODOT or add --godot path, or open the project in the editor once."
    for _ in range(2):
        said = subprocess.run([godot, "--headless", "--path", str(project), "--import"], capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=300, stdin=subprocess.DEVNULL)
    wrong = [l for l in (said.stdout + said.stderr).splitlines() if "ERROR" in l]
    return "Imported" + (", with errors:\n" + "\n".join(wrong[:6]) if wrong else " without errors.")


def put(text, section, key, value):
    """Sets key=value under [section] of a project.godot file, unless the project already has that key."""
    found = re.search(rf"^\[{re.escape(section)}\]\n(.*?)(?=^\[|\Z)", text, re.M | re.S)
    if not found:
        return text.rstrip("\n") + f"\n\n[{section}]\n\n{key}={value}\n"
    if re.search(rf"^{re.escape(key)}=", found[1], re.M):
        return text
    body = found[1].rstrip("\n") or "\n"
    return text[:found.start(1)] + f"{body}\n{key}={value}\n\n" + text[found.end():]


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("project")
    p.add_argument("--new", metavar="NAME", help="start a new project in this folder")
    p.add_argument("--place", choices=places(), default="shop", help="what the new project starts in")
    p.add_argument("--only", nargs="+", choices=PARTS, default=ORDER)
    p.add_argument("--font", choices=sorted(f.stem for f in (KIT / "fonts").glob("*.ttf")))
    p.add_argument("--font-size", type=int, default=26)
    p.add_argument("--sounds", nargs="*", default=[])
    p.add_argument("--godot")
    a = p.parse_args()
    project = Path(a.project).resolve()
    settings = project / "project.godot"
    if not settings.exists():
        if not a.new:
            sys.exit(f"{project} has no project.godot. To start a project there: --new \"Name of the game\"")
        new_project(project, a.new, a.place)
    text = settings.read_text(encoding="utf-8").replace("\r\n", "\n")
    done, left_out = [], []
    taken = taken_names(project, text)
    for part in [o for o in ORDER if o in a.only]:
        if PARTS[part] in taken:
            left_out.append(f"{PARTS[part]}: the game already has something with this name")
            continue
        to = project / "kit" / f"{part}.gd"
        to.parent.mkdir(exist_ok=True)
        if not to.exists():
            shutil.copyfile(KIT / f"{part}.gd", to)
            done.append(PARTS[part])
        text = put(text, "autoload", PARTS[part], f'"*res://kit/{part}.gd"')
        if part == "stage" and "Figure" in taken:
            left_out.append("Figure: the game already has a class with this name")
        elif part == "stage" and not (project / "kit" / "figure.gd").exists():
            shutil.copyfile(KIT / "figure.gd", project / "kit" / "figure.gd")
    if a.font and (project / "kit" / "theme.tres").exists():
        left_out.append("the font: kit/theme.tres exists, change its default_font there")
    elif a.font:
        for f in (f"{a.font}.ttf", f"{a.font}-OFL.txt"):
            (project / "fonts").mkdir(exist_ok=True)
            if not (project / "fonts" / f).exists():
                shutil.copyfile(KIT / "fonts" / f, project / "fonts" / f)
        theme = project / "kit" / "theme.tres"
        theme.parent.mkdir(exist_ok=True)
        write(theme, f'[gd_resource type="Theme" load_steps=2 format=3]\n\n[ext_resource type="FontFile" path="res://fonts/{a.font}.ttf" id="1"]\n\n[resource]\n'
                         f'default_font = ExtResource("1")\ndefault_font_size = {a.font_size}\n')
        text = put(text, "gui", "theme/custom", '"res://kit/theme.tres"')
        done.append(f"font {a.font}")
    write(settings, text)
    if "sound" in a.only and "Sound" not in taken and importlib.util.find_spec("numpy") is None:
        left_out.append("all sounds: they are made with numpy. `pip install numpy`, then run this again")
    elif "sound" in a.only and "Sound" not in taken:
        audio = project / "audio"
        want = [s for s in dict.fromkeys(["ui_move", "ui_ok", "ui_back", "refuse", "voice", *a.sounds])
                if not (audio / f"{s}_1.wav").exists() and not (audio / f"{s.replace(':', '_')}.wav").exists()]
        if want:
            made = subprocess.run([sys.executable, str(HERE / "make_sounds.py"), str(audio), *want], capture_output=True, text=True, encoding="utf-8")
            if made.returncode:
                left_out.append(f"some sounds. {made.stderr.strip()[-900:]}")
            done += made.stdout.split(" in ")[:1]
    print("Added: " + (", ".join(done) or "nothing new") + ". How to use each part is at the top of its file in res://kit/.")
    if left_out:
        print("Left out:\n" + "\n".join(f"- {x}" for x in left_out))
    print(import_project(project, a.godot))


if __name__ == "__main__":
    main()
