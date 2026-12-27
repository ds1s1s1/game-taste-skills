<div align="center">

**English** &middot; [العربية](README.ar.md)

</div>

<p align="center">
  <img src="assets/banner.png" alt="A clichéd horror line struck out in red pen and rewritten by hand: 'The darkness knows your name' replaced with 'You left the light on over the sink.'">
</p>

<h1 align="center">Game Taste Skills</h1>

<p align="center">
  <b>Game design taste for coding agents: 750 principles across 5 genres, each genre with its own rejection gate.</b>
</p>

<p align="center">
  <a href="#installation">Install</a> ·
  <a href="#skills">Skills</a> ·
  <a href="#how-it-works">How it works</a> ·
  <a href="#inside-each-entry">Inside each entry</a> ·
  <a href="#sources">Sources</a>
</p>

<p align="center">
  <a href="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml"><img alt="validate" src="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="license: MIT" src="https://img.shields.io/badge/license-MIT-0f3d33"></a>
  <img alt="tastes: 750" src="https://img.shields.io/badge/tastes-750-d92f24">
  <img alt="genres: 5" src="https://img.shields.io/badge/genres-5-d92f24">
  <img alt="sources: 204" src="https://img.shields.io/badge/sources-204-0f3d33">
</p>

Coding agents write clean dialogue systems, working UIs, and solid procedural generation — and then you launch the game and it feels lifeless. Characters explain their feelings, the monster is a patrol path, and the shop is a spreadsheet. The code works; what's missing is taste.

This library gives your agent concrete, checkable taste principles for one genre at a time. Here are a few examples from inside:

<p align="center">
  <img src="assets/dead-vs-alive.png" alt="Four dialogue lines from four genres, each shown dead and crossed out next to the alive version.">
</p>

> [!NOTE]
> The entry body text inside `skills/` is written in Arabic, with English titles, technical terms, and many English dialogue samples. English prompts work cleanly with Claude, and the dialogue files also include dedicated guidance for writing and localizing game text in Arabic.

## Installation

**In Claude Code**

```text
/plugin marketplace add ds1s1s1/game-taste-skills
/plugin install game-taste-skills@game-taste-skills
```

**In Antigravity:** clone the repo as a full plugin.

```bash
git clone https://github.com/ds1s1s1/game-taste-skills ~/.gemini/config/plugins/game-taste-skills
```

**Any tool that supports `SKILL.md`** (Cursor, Codex, and others): copy the skill folder you need into your project's skills directory. Each skill folder is self-contained.

```bash
git clone https://github.com/ds1s1s1/game-taste-skills
mkdir -p my-game/.agents/skills
cp -r game-taste-skills/skills/psychological-horror-taste my-game/.agents/skills/
```

In Claude Code the skills folder is `.claude/skills`, and in Cursor `.cursor/skills` or `.agents/skills` works. If a skill doesn't show up, check your tool's docs since paths can shift between versions.

Then prompt naturally:

> Design the boss for zone two using the action roguelite skill, and run it through the taste gate.

> Review the dialogue in scene three. It reads like AI wrote it.

## Skills

| Skill | Genre | Benchmark games |
| --- | --- | --- |
| [`narrative-mystery-taste`](skills/narrative-mystery-taste/SKILL.md) | Narrative adventure & mystery | Inscryption, Mouthwashing, Firewatch, Outer Wilds |
| [`noir-detective-taste`](skills/noir-detective-taste/SKILL.md) | Investigation, deduction & noir | Papers, Please, Obra Dinn, Golden Idol, Disco Elysium |
| [`cozy-sim-story-taste`](skills/cozy-sim-story-taste/SKILL.md) | Cozy management sim with story | Stardew Valley, Spiritfarer, Dave the Diver, Potion Craft |
| [`action-roguelite-story-taste`](skills/action-roguelite-story-taste/SKILL.md) | Story-rich action roguelite | Hades, Hollow Knight, Nine Sols, Katana ZERO |
| [`psychological-horror-taste`](skills/psychological-horror-taste/SKILL.md) | Psychological horror & survival | Signalis, Silent Hill 2, SOMA, Darkwood |

Each skill has **150 entries**, split evenly into 30 per pillar: gameplay, story, dialogue, visuals/UI/environment, and characters. The dialogue pillar also includes Arabic-specific entries covering register, pronouns, localizing sarcasm and wordplay, and RTL layout inside dialogue bubbles.

The whole library is about **465,000 words** and cites **204 unique sources**.

## How it works

The library is large, so the agent never loads it all. Each `SKILL.md` contains a routing table that maps a task (boss fight, twist, shop, safe room) to the exact entry numbers that apply, so the agent reads only the handful it needs.

<p align="center">
  <img src="assets/how-it-works.png" alt="Four steps: you ask, the agent reads 3 to 5 of 150 entries, writes the dead version first, then passes the rejection gate.">
</p>

Each skill also ships a standalone `TASTE_GATE.md`: ten instant-reject tells, ten review questions where every answer requires concrete evidence, and an Arabic localization check.

Example from a real run: when asked for a character who greets the protagonist after each death, the rejection condition in entry `03: 1` threw out the generic fallback line ("Welcome back") and forced enemy-specific lines tied to smell, sound, and what was dripping off her clothes.

Numbers inside entries (milliseconds, ratios, line lengths) are starting points to test, not hard laws. Your vision for your game overrides any entry here.

## Inside each entry

Every entry uses the same seven sections. Here is an annotated entry from the horror skill:

<p align="center">
  <img src="assets/taste-anatomy.png" alt="One entry with its seven sections annotated: human core, practical execution, alive vs dead, sourced examples, production, limits, and taste test.">
</p>

The full text is in [`03_dialogue_taste.md`](skills/psychological-horror-taste/references/03_dialogue_taste.md), entry 23.

## Sources

Every skill includes `references/00_sources_and_benchmarks.md`, covering the genre's audience, benchmark games, why copycats fall flat, and the source list: GDC talks, developer blogs and postmortems, interviews, and Steam review analyses. Every external link inside an entry must be registered in this file, and the validator rejects unregistered URLs.

Attributed statements were checked against the page or talk itself. Descriptions of what happens in-game are written as observations without attributing quotes. A few pages block automated reading and could not be checked that way.

## Repository layout

```text
skills/<name>/
  SKILL.md                 routing table: task -> entry numbers
  TASTE_GATE.md            instant rejects, 10 questions, Arabic check
  references/
    00_sources_and_benchmarks.md
    01_gameplay_taste.md
    02_story_taste.md
    03_dialogue_taste.md
    04_visuals_ui_env_taste.md
    05_character_taste.md
scripts/validate_skills.py
```

## Validation

```bash
python scripts/validate_skills.py
```

Uses the standard library only. Checks that each pillar has 30 entries in order with all seven sections, that internal links and routing-table entry numbers are valid, and that every external URL is registered in the sources file. It does not grade writing quality.

## Contributing

Found a dead link, a misattributed quote, or an inaccurate game example? [Open an issue](https://github.com/ds1s1s1/game-taste-skills/issues/new/choose) with the entry number. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before sending changes.

## License

[MIT](LICENSE). Game titles belong to their owners and are mentioned for commentary. The images use [IBM Plex Sans Arabic](https://github.com/IBM/plex) and [Aref Ruqaa](https://github.com/aliftype/aref-ruqaa), both under the SIL Open Font License.
