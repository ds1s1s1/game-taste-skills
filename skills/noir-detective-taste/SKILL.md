---
name: noir-detective-taste
description: >-
  Use when designing, writing, critiquing, or revising a detective, deduction, interrogation, or
  desk and document-inspection game (games like Papers, Please, The Case of the Golden Idol,
  Return of the Obra Dinn, Her Story, The Roottrees are Dead, Disco Elysium, Ace Attorney,
  Pentiment, Shadows of Doubt). Covers the deduction loop, case structure, clue fairness,
  interrogation dialogue, noir lighting, desk UI, and suspects, and any case in this genre that
  feels guessable, over-explained, or AI-written.
---

# Noir detective, deduction, and desk mystery

The player wants to be the detective. They pay for the moment they work it out in their own head, and for the feel of the job: a page turned over, a stamp coming down with weight, one file contradicting another. If the hero deduces for them, or the game accepts a guess, the only reason they bought it is gone.

**Compass:** the evidence is fair, the deduction belongs to the player, and the verdict has a human price.

**Benchmark games:** Papers, Please; The Case of the Golden Idol; Return of the Obra Dinn; Lacuna; Her Story; The Roottrees are Dead; Disco Elysium; Ace Attorney; Overboard!; Pentiment; Shadows of Doubt.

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
| Detective game idea or deduction loop | 01: 2, 3, 4, 8, 20 |
| Building a case from scratch | 01: 6 · 02: 4, 6, 7 (add 01: 29 if crimes are generated) |
| Desk, documents, and stamps | 01: 1, 11, 12, 21 · 04: 11, 13 |
| Interrogation or confrontation | 01: 13, 15 · 03: 6, 8, 14, 18 |
| Writing a suspect's lie | 03: 11, 19, 21 · 05: 26 |
| Hints, difficulty, and player mistakes | 01: 9, 18, 19, 26, 28 |
| Closing the case and the verdict | 02: 11, 14, 20, 30 |
| Arabic dialogue or localization | 03: 26, 27, 28, 29, 30 |
| Noir palette and lighting | 04: 1, 2, 4, 25, 26 |
| Desk UI or evidence notebook | 04: 11, 14, 15, 17, 20 |
| Crime scene | 04: 23, 24 · 03: 22 |
| Suspect or witness | 05: 3, 11, 22, 23 |
| Detective, partner, or adversary | 05: 1, 10, 14, 28 |
| Existing work that feels flat or AI-written | 03: 2, 5, 20 · 01: 24, 25 |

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
