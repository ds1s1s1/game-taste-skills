<div align="center">

**English** &middot; [العربية](README.ar.md)

</div>

<p align="center">
  <img src="assets/banner.png" alt="A script page. The horror cliché 'The darkness knows your name' is struck out in red pen, and rewritten by hand as 'You left the light on over the sink.'">
</p>

<h1 align="center">Game Taste Skills</h1>

<p align="center">
  <b>Five skills that teach coding agents what makes a game feel alive, one genre at a time.</b>
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#the-five-skills">The five skills</a> ·
  <a href="#how-it-works">How it works</a> ·
  <a href="#inside-an-entry">Inside an entry</a> ·
  <a href="#sources">Sources</a>
</p>

<p align="center">
  <a href="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml"><img alt="validate" src="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="license: MIT" src="https://img.shields.io/badge/license-MIT-0f3d33"></a>
</p>

Ask a coding agent for a game and you get a clean dialogue system, a working UI, and solid procedural generation. Then you press play and nobody is home. Characters announce their feelings, the monster is a patrol path, and the shop is a spreadsheet.

These skills give the agent specific rules it can apply and be held to. Four of them, before and after:

<p align="center">
  <img src="assets/dead-vs-alive.png" alt="Four lines from four genres. Each row shows a dead line struck out, next to the living version that replaces it.">
</p>

## Install

**Any agent that reads `SKILL.md`** (Claude Code, Codex, Cursor, and others):

```bash
npx skills add ds1s1s1/game-taste-skills
```

Add `--skill psychological-horror-taste` to install only the genre you are making.

**Claude Code, as a plugin:**

```text
/plugin marketplace add ds1s1s1/game-taste-skills
/plugin install game-taste-skills@game-taste-skills
```

**Antigravity, as a plugin:**

```bash
git clone https://github.com/ds1s1s1/game-taste-skills ~/.gemini/config/plugins/game-taste-skills
```

**By hand:** each folder in `skills/` is self-contained. Copy the one you need into your project's skills folder (`.claude/skills` for Claude Code, `.agents/skills` for most others).

Then ask the way you always do:

> Design the boss for zone two and run it through the taste gate.

> Review the dialogue in scene three. It reads like AI wrote it.

> My shop loop works but it's boring. Find out why.

## The five skills

| Skill | Genre | Games it learns from |
| --- | --- | --- |
| [`narrative-mystery-taste`](skills/narrative-mystery-taste/SKILL.md) | Narrative adventure and mystery | Inscryption, Mouthwashing, Firewatch, Outer Wilds |
| [`noir-detective-taste`](skills/noir-detective-taste/SKILL.md) | Investigation, deduction, and desk work | Papers, Please, Obra Dinn, Golden Idol, Disco Elysium |
| [`cozy-sim-story-taste`](skills/cozy-sim-story-taste/SKILL.md) | Cozy management sim with a story | Stardew Valley, Spiritfarer, Dave the Diver, Potion Craft |
| [`action-roguelite-story-taste`](skills/action-roguelite-story-taste/SKILL.md) | Action roguelite and metroidvania with a story | Hades, Hollow Knight, Nine Sols, Katana ZERO |
| [`psychological-horror-taste`](skills/psychological-horror-taste/SKILL.md) | Psychological horror and survival | Signalis, Silent Hill 2, SOMA, Darkwood |

Each skill holds 150 entries, 30 for each of five pillars: gameplay, story, dialogue, visuals (color, UI, environments), and characters. That makes 750 in all.

The advice works in any engine. Where an entry names a node or a property, it uses Godot 4, and the agent translates it for Unity, Unreal, or your own engine.

## How it works

<p align="center">
  <img src="assets/how-it-works.png" alt="Four steps: you ask, the agent reads 3 to 5 of 150 entries, writes the dead version first, then goes through the rejection gate.">
</p>

1. **Route.** `SKILL.md` is a short table that maps a task (boss, twist, shop, safe room) to entry numbers. The agent opens only those, so a library of 750 entries costs you a few pages of context.
2. **Write the dead version first.** The agent states in a line or two what its first idea would have produced, then builds something that differs from it in a way the player can see, hear, or touch.
3. **Pass the gate.** `TASTE_GATE.md` has ten instant rejects and ten questions, and every "yes" needs evidence from the work itself. A last check asks whether someone who has only that page could follow it and build it. Whatever fails is rebuilt.
4. **Report.** You get a short list of the entries used, what each one changed, and what could not be verified.

Your vision for your game outranks every entry. When the two conflict, the agent follows you and says so in one line. Numbers in the entries (milliseconds, ratios, line lengths) are starting points to test, not laws.

## Inside an entry

Every entry has the same seven sections. This one is from the horror skill, shortened:

<p align="center">
  <img src="assets/taste-anatomy.png" alt="One entry with its seven sections: human core, in practice, dead vs alive, in real games, in production, limits, and taste test.">
</p>

Read it in full: [Give the threat an address](skills/psychological-horror-taste/references/03_dialogue_taste.md#23-give-the-threat-an-address). You can also browse any pillar file like a book. Each one opens with an index.

## Sources

The entries draw on GDC talks, developer blogs and postmortems, interviews, and analyses of Steam reviews. Every skill lists its own in `references/00_sources_and_benchmarks.md`, next to a look at the genre's audience and why imitators of its best games fail.

- Every link in an entry must be registered in that list, and the validator rejects any that is not.
- Statements credited to a source were compared with the text of the page or talk. A few pages block automated reading and could not be checked that way.
- What happens inside a game is written as an observation, with no quote attached.

## Localizing into Arabic

The dialogue files include entries on writing Arabic for games: register, gendered grammar that gives away a culprit, plural forms, rebuilding jokes and wordplay, and right-to-left dialogue boxes. The samples are in Arabic with English glosses, so you can follow them without reading the language.

The whole library also exists in Arabic, with the same entry numbers, in each skill's `references/ar/` folder.

## Repository layout

```text
skills/<name>/
  SKILL.md                 routing table: task -> entry numbers
  TASTE_GATE.md            instant rejects, ten questions, text and clarity checks
  references/
    00_sources_and_benchmarks.md
    01_gameplay_taste.md
    02_story_taste.md
    03_dialogue_taste.md
    04_visuals_ui_env_taste.md
    05_character_taste.md
    ar/                    the same files in Arabic
scripts/validate_skills.py
```

`python scripts/validate_skills.py` checks the structure: 30 entries per pillar with all seven sections, valid links and entry numbers, registered sources, and the same links in both languages. It uses the standard library only and does not grade the writing.

## Contributing

Found a dead link, a source that does not say what an entry claims, or a wrong detail about a game? [Open an issue](https://github.com/ds1s1s1/game-taste-skills/issues/new/choose) with the entry number. Read [CONTRIBUTING.md](CONTRIBUTING.md) before sending a change.

## License

[MIT](LICENSE). Game titles belong to their owners and are mentioned for commentary. The images use [IBM Plex](https://github.com/IBM/plex), [Reenie Beanie](https://fonts.google.com/specimen/Reenie+Beanie), and [Aref Ruqaa](https://github.com/aliftype/aref-ruqaa), all under the SIL Open Font License.
