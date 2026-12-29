---
name: psychological-horror-taste
description: >-
  Use when designing, writing, critiquing, or revising a psychological horror or narrative
  survival-horror game (games like Signalis, Silent Hill 2, SOMA, Darkwood, Alan Wake 2, OMORI,
  Little Nightmares, FAITH, Crow Country, Amnesia: The Bunker). Covers the dread and resource
  loop, stalkers and monsters, puzzles, story, dialogue, notes, lighting, sound, UI, and
  characters, and any scene in this genre that leans on jumpscares, vague prophecy, or AI-written
  fear.
---

# Psychological horror and narrative survival

A jumpscare is over in half a second and takes the tension with it. This player is after dread: an empty corridor they walk slowly because they know what noise costs, a small bag that makes them leave behind something they need, and a story that ends with the understanding that the monster knew something about them. They hate standing by as a spectator as much as they hate growing stronger than their fear.

**Compass:** fear comes from the player's own decision, the monster is the shape of the wound, and the darkness can be read.

**Benchmark games:** Signalis, Little Nightmares, Darkwood, Alan Wake 2, Silent Hill 2, SOMA, OMORI, FAITH: The Unholy Trinity, Crow Country, Amnesia: The Bunker.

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
| Horror game idea or core loop | 01: 1, 2, 5, 10 · 02: 1 |
| Resources, bag, and weapon | 01: 3, 6, 11, 20 · 04: 13 |
| Safe room, map, and pacing | 01: 7, 16, 23 · 04: 15 |
| Puzzle | 01: 9, 12, 13 |
| One full scare sequence or level | 01: 1, 2 · 04: 26, 27 |
| Main threat, start to finish | 05: 1, 7, 13 · 01: 15 · 04: 27 |
| Monster or stalker behavior | 01: 15, 17, 21 · 05: 13, 22 |
| Monster shape | 05: 1, 2, 4, 7, 17 |
| Psychological reveal or twist | 02: 2, 8, 27, 30 |
| Endings | 02: 7, 11, 15 · 01: 25 · 05: 30 |
| Dialogue of a character in shock | 03: 1, 4, 5, 13 |
| Notes, recordings, and inspect text | 03: 14, 17, 25 · 02: 14 |
| Arabic dialogue or localization | 03: 26, 27, 28, 29, 30 |
| Light and darkness | 04: 1, 21, 23, 24 |
| Sound and silence | 04: 27, 28, 29 · 01: 2 |
| Horror UI | 04: 11, 12, 17, 19 |
| Hero or a doubtful ally | 05: 5, 8, 9, 20 |
| Existing work that feels flat or AI-written | 03: 5, 23 · 01: 1, 18 · 02: 27 |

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
