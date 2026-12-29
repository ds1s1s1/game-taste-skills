---
name: action-roguelite-story-taste
description: >-
  Use when designing, writing, critiquing, or revising an action roguelite, metroidvania, 2D
  soulslike, or fast combat and exploration game with story and characters (games like Hades,
  Hollow Knight, Nine Sols, Katana ZERO, Dead Cells, Celeste, Ori, Hyper Light Drifter, Hotline
  Miami, Blasphemous, Tunic). Covers combat feel, run structure, bosses, level layout, story
  across deaths, dialogue, readability, UI, and characters, and any fight or scene in this genre
  that feels weightless, unreadable, or AI-written.
---

# Action roguelite with story

The player judges the game on the first hit: did the frame hold for an instant, did the enemy recoil, did the blade meet something with mass? They stay for a second reason: a world worth dying in fifty times, and characters who remember that it happened.

**Compass:** the hands come first, the fight stays readable in the chaos, and death moves the story.

**Benchmark games:** Hades, Hollow Knight, Nine Sols, Katana ZERO, Dead Cells, Celeste, Ori, Hyper Light Drifter, Hotline Miami, Blasphemous, Tunic.

The project owner's vision outranks every entry here. When they conflict, follow the owner and mention the conflict in one line.

To build the game itself, play it and polish it, work with the `game-director` skill next to this one, if it is installed. This file is the taste; that one is the work.

## How to work

1. **Name the task.** Take the closest row in "Start here." If two rows fit, or none does, choose by title before you open anything: `grep '^## [0-9]' references/0[1-5]_*.md` lists all 150 titles. Still 3 to 5 in total.
2. **Read 3 to 5 entries, and only those.** A single line, icon, or sound needs 1 or 2. A whole pillar file floods the context, so search for `^## 07\.` and read from that line to the next `## ` heading, or use a shell. This prints entries 07 and 12 without their game examples and production notes; drop `&& !s` when you want those, for example to implement the entry in an engine:
   ```bash
   awk '/^## /{p=/^## (07|12)\./; s=0} /^### /{s=/^### [45]\./} p && !s' references/01_gameplay_taste.md
   ```
   Settle what each entry changes in this task; that line goes in the pass report. If an entry changes nothing here, drop it, and open another only if you are left with fewer than 3.
3. **Write the dead version first.** One or two lines: how would this come out if you shipped your first idea? Then build something that differs from it in a way the player can see, hear, or touch. Make one strong difference, not five small ones: each entry should sharpen the main idea, not bring its own mechanic. Entries often describe a system for a whole game; for one scene or page, take only the part that fits. Never reuse an entry's own example. "Dead vs alive" in each entry shows how big that difference should be.
4. **Run the gate.** Answer [TASTE_GATE.md](./TASTE_GATE.md) and the "Taste test" of every entry you used, with evidence taken from the output itself. If anything fails, rebuild that part and check again. You are done when every item that applies passes, or is named in the report as a known miss with its reason, and the pass report is in your reply.

The pass report, with the entries and the dead version in it, belongs in your reply. The delivered file stays clean.

Numbers in the entries (timings, ratios, lengths) are starting points to test in the game. Engine names are Godot 4; in another engine, use its equivalent.

## Start here

`01: 4` means entry 4 in the file that starts with `01`.

| Task | Entries |
| :--- | :--- |
| Hit feel and movement | 01: 1, 3, 4, 20, 22 |
| Parry, defense, and resources | 01: 5, 6, 11, 26, 28 |
| Run structure and permanent progression | 01: 9, 18, 21, 24 · 02: 1 |
| Rooms, levels, and procedural generation | 01: 10, 14, 27 · 04: 21, 30 |
| Boss | 01: 2, 16 · 05: 8, 9, 19 · 02: 10 |
| Boss together with its lines | 01: 2, 16 · 02: 10 · 03: 7 |
| Exploration map and gates | 01: 15, 19 · 02: 2 · 04: 17, 26 |
| Story across repeated runs | 02: 1, 11, 14, 16 · 03: 1 |
| What the hub cast says after a death | 03: 1, 5, 7, 19 · 02: 1, 14 |
| Fast dialogue during action | 03: 2, 3, 8, 14 |
| Boss or rival dialogue | 03: 7, 12, 22 · 05: 11, 21 |
| Arabic dialogue or localization | 03: 25, 26, 27, 28, 29 |
| Combat readability and color | 04: 1, 2, 5, 8, 30 |
| Combat UI or build choices | 04: 12, 14, 15, 16 |
| Hero or companion design | 05: 1, 3, 4, 10 |
| Existing work that feels flat or AI-written | 03: 14, 19 · 01: 9, 24 · 04: 4 |

## Files

| File | Contents |
| :--- | :--- |
| [01_gameplay_taste.md](./references/01_gameplay_taste.md) | Play and systems, 30 entries |
| [02_story_taste.md](./references/02_story_taste.md) | Story and structure, 30 entries |
| [03_dialogue_taste.md](./references/03_dialogue_taste.md) | Dialogue, plus writing and localizing Arabic, 30 entries |
| [04_visuals_ui_env_taste.md](./references/04_visuals_ui_env_taste.md) | Color (1 to 10), UI (11 to 20), environments and light (21 to 30) |
| [05_character_taste.md](./references/05_character_taste.md) | Characters, 30 entries |
| [00_sources_and_benchmarks.md](./references/00_sources_and_benchmarks.md) | Audience, benchmark games, why imitators die, and the source list. Read it when choosing a whole game idea or checking a source, and skip it for a task inside an existing game |
| [TASTE_GATE.md](./TASTE_GATE.md) | The rejection gate and the pass report |
| [references/ar/](./references/ar/) | The same files in Arabic, with the same entry numbers. Use them when the user wants to read the entries in Arabic |
