---
name: narrative-mystery-taste
description: >-
  Use when designing, writing, critiquing, or revising a narrative mystery or psychological
  thriller game: walking sim, time loop, first-person story game, surreal twist (games like
  Inscryption, Mouthwashing, Dredge, Firewatch, Oxenfree, Outer Wilds, Inside, What Remains of
  Edith Finch). Covers core loop, twists and endings, dialogue, color, UI, environments, and
  characters, and any scene in this genre that feels generic, over-explained, or AI-written. For
  deduction and desk work use noir-detective-taste; for survival horror use psychological-horror-
  taste.
---

# Narrative mystery and psychological thriller

The player walks in easily and leaves shaken. They want 3 to 12 focused hours, controls they understand in minutes, and no combat system or skill tree in the way. What they pay for is the reveal: one piece of information that rearranges everything they saw before it, spoken by ordinary people who dodge, joke, and lie to themselves.

**Compass:** every mechanic serves the emotional reveal, and every reveal leads back to a small human wound.

**Benchmark games:** Inscryption, Mouthwashing, Dredge, Firewatch, Oxenfree, Outer Wilds, Inside, What Remains of Edith Finch, Night in the Woods, Citizen Sleeper.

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
| New game idea or core loop | 01: 1, 2, 3, 22 · 02: 25 |
| The first 15 minutes | 02: 6 · 01: 15, 23 · 05: 4 |
| Twist or reveal | 02: 1, 5, 27, 28 · 01: 6 |
| One scene of discovery | 02: 5, 28 · 04: 22, 27 |
| Ending | 02: 10, 22, 30 · 01: 30 |
| Dialogue scene between two characters | 03: 5, 8, 10, 24 |
| Dialogue while walking | 03: 1, 2, 14, 22 · 01: 16 |
| Notes and documents in the world | 02: 17 · 03: 12, 16 |
| Arabic dialogue or localization | 03: 26, 27, 28, 29, 30 |
| Palette and scene lighting | 04: 2, 3, 6, 7, 23 |
| UI, inventory, or evidence log | 04: 12, 15, 17, 19 |
| A place that tells a story | 04: 22, 27, 30 |
| Hero or companion | 05: 2, 4, 8, 29 |
| Antagonist | 05: 3, 18, 21, 27 |
| Existing work that feels flat or AI-written | 03: 11, 20 · 01: 23, 29 · 05: 19 |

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
