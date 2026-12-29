---
name: cozy-sim-story-taste
description: >-
  Use when designing, writing, critiquing, or revising a cozy, shopkeeping, farming, crafting,
  bartending, or management sim with story and characters (games like Stardew Valley, Spiritfarer,
  Dave the Diver, Potion Craft, Moonlighter, Cult of the Lamb, Strange Horticulture, Coffee Talk,
  Recettear, VA-11 Hall-A, A Short Hike). Covers the daily loop, crafting feel, economy, story,
  dialogue, palette, UI, and villagers or customers, and any scene in this genre that feels like a
  spreadsheet, sugary, or AI-written.
---

# Cozy management sim with story

The player comes back every night because their hands know the work: grinding, watering, arranging a shelf, pouring a cup. That quiet ritual is what lets the story say heavy things about loss, rent, and loneliness without scaring them off. Warmth with no friction turns to sugar, and management with no people turns into a spreadsheet.

**Compass:** the craft is felt in the hands, people have lives without you, and warmth is earned.

**Benchmark games:** Dave the Diver, Moonlighter, Potion Craft, Cult of the Lamb, Spiritfarer, Stardew Valley, Strange Horticulture, Coffee Talk, Recettear, VA-11 Hall-A, A Short Hike.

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
| Game idea or daily loop | 01: 1, 7, 8, 17 · 02: 2 |
| First day or onboarding | 01: 2, 8, 17 · 02: 28 |
| Crafting, cooking, or alchemy | 01: 2, 21, 29 · 04: 12, 28 |
| Shop, pricing, and haggling | 01: 3, 18, 20 · 04: 15 |
| Economy, balance, and upgrades | 01: 4, 9, 10, 26, 28 |
| Long story, 15 to 40 hours | 02: 12, 21, 28, 30 |
| Farewell or loss | 02: 1, 9, 11, 23 · 05: 30 |
| Customer or resident dialogue | 03: 1, 3, 7, 9, 13 |
| Repeat dialogue once the new lines run out | 03: 19 · 05: 6, 18 |
| Arabic dialogue or localization | 03: 27, 28, 29, 30 |
| Palette, seasons, and lighting | 04: 1, 3, 6, 27 |
| UI, recipe book, and menus | 04: 11, 13, 16, 18 |
| A place that feels lived in | 04: 22, 25, 29, 30 |
| Villager or customer design | 05: 1, 7, 11, 13, 20 |
| Existing work that feels flat or AI-written | 03: 11, 19 · 01: 24, 30 · 02: 29 |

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
