<div align="center">

**English** &middot; [العربية](README.ar.md)

</div>

<p align="center">
  <img src="assets/banner.png" alt="A script page. The horror cliché 'The darkness knows your name' is struck out in red pen, and rewritten by hand as 'You left the light on over the sink.'">
</p>

<h1 align="center">Game Taste Skills</h1>

<p align="center">
  <b>Your coding agent makes games that run. This teaches it to play them, look at them, and fix what a player would feel.</b>
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#what-changes">What changes</a> ·
  <a href="#the-game-director">The game director</a> ·
  <a href="#the-kit">The kit</a> ·
  <a href="#the-five-genres">The five genres</a> ·
  <a href="#does-it-work">Does it work?</a>
</p>

<p align="center">
  <a href="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml"><img alt="validate" src="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="license: MIT" src="https://img.shields.io/badge/license-MIT-0f3d33"></a>
</p>

Ask a coding agent for a game and it writes code that runs. It has never seen that game. It does not know that the hero is a dot, that the hit makes no sound, that the text is gone before you finish reading, or that nothing happens between second 20 and second 70. So it tells you the game is ready.

## What changes

<p align="center">
  <img src="assets/before-after.jpg" alt="Three games, each made twice from the same sentence. Without the skill: small circles on a dark grid, a flat brown tea shop, a dark pool where the player cannot be found. With the skill: a hooded fighter in a crypt, a lit tea shop with a customer talking, a caretaker by a pool with a drowned woman.">
</p>

Same sentence, same small model (Claude Haiku 5.5), one try each. No artist, no asset files. [How this was tested, and what it does not prove](#does-it-work).

## Install

**Any agent that reads `SKILL.md`** (Claude Code, Codex, Cursor, and others):

```bash
npx skills add ds1s1s1/game-taste-skills
```

**Claude Code, as a plugin:**

```text
/plugin marketplace add ds1s1s1/game-taste-skills
/plugin install game-taste-skills@game-taste-skills
```

**Antigravity, as a plugin:**

```bash
git clone https://github.com/ds1s1s1/game-taste-skills ~/.gemini/config/plugins/game-taste-skills
```

**By hand:** each folder in `skills/` is self-contained. Copy the ones you need into your project's skills folder (`.claude/skills` for Claude Code, `.agents/skills` for most others).

The tools need Python 3.9 and Godot 4.4 or later. Tell your agent where Godot is, or set the `GODOT` environment variable. The sound maker also needs `numpy`.

Then ask the way you always do:

> Make me a small horror game. I am closing a public pool alone at night.

> My game works, but it feels like a prototype. Play it, show me what is wrong, and fix it.

> Is it any good? Do not change anything, just play it and tell me.

## The game director

[`game-director`](skills/game-director/SKILL.md) turns the agent from a programmer into the person who is responsible for the game. It writes one page first: the sentence a player will tell a friend, the one verb, the curve of the run. It makes ten seconds that feel finished before it makes a second room. Then it goes around this loop, at least three times:

1. **Play.** A bot plays your real game, from start to end, with real button presses. It plays on a save folder of its own, and nothing appears on your screen (on a Mac a window opens; the skill asks you first). A minute of play takes about fifteen seconds.
2. **Look.** The run comes back as one sheet of pictures under a timeline, and as a film with sound if you want one.
3. **Measure.** The report names what a player would feel, with the evidence.
4. **Fix the three worst things.** Then play again and compare.

<p align="center">
  <img src="assets/playtest-sheet.jpg" alt="The sheet of one run: a timeline of movement, presses, sounds and texts, and twelve pictures of a tea shop game from its first second to its ending.">
</p>

What the report can find: buttons that nothing answers. Hits without weight. A hero who is a dot, or a plain circle, or gets lost in the picture. Text that is too small, too faint, cut off, or gone too soon. A page of instructions at the start. Dead stretches. Every picture the same. Silence, or a mix that drowns the hits. A game that is over in a minute when you asked for four. Errors, and places where the bot got stuck.

What it cannot find is whether your game is fun. The skill says so, and gives you a [ten-minute test with a real person](skills/game-director/references/people.md) to run instead.

## The kit

Most small games look like circles on a grid because the agent has no artist. So the skill brings an art department and a sound studio, written in code. One command starts a project with all of it:

<p align="center">
  <img src="assets/kit-places.jpg" alt="Six places a new project can start in: a tea shop, a crypt, a swimming pool at night, an office, a street in the snow, and a forest path.">
</p>

These are the six places a new project can start in: `--place shop`, `crypt`, `pool`, `office`, `street` or `forest`. Everything in them is GDScript you can read and change, and there is no picture file anywhere.

- **Places:** the six above, or your own from 11 surfaces, 32 things, walls, lights, weather. **People:** 8 bodies, 11 heads, 12 things to hold; they walk, breathe, blink and swing an axe.
- **Feel:** one call gives a hit its frozen moment, shake, flash, sparks, sound and rumble, in proportion.
- **Sound:** 43 effects in four variations, 10 loops and 7 pieces of music, made on your computer. No samples, no license to check.
- **Dialogue** with timing, silence, interruptions and choices, written as plain text.
- **A pause menu** with volume, screen shake, flashes, text speed and text size, for keyboard, mouse and gamepad.
- **Eight looks** for the whole picture, a camera that looks ahead, and seven open fonts, one of them for Arabic.

The kit draws in 2D. In a 3D game you still get the playtest, the hit feel, the sound, the dialogue and the menu. In another engine you get the method and the five genres, without the tools.

## The five genres

The director knows how to work. These know what is worth making. Each one is a skill of its own, so you can also install only the genre you need with `--skill psychological-horror-taste`.

| Skill | Genre | Games it learns from |
| --- | --- | --- |
| [`narrative-mystery-taste`](skills/narrative-mystery-taste/SKILL.md) | Narrative adventure and mystery | Inscryption, Mouthwashing, Firewatch, Outer Wilds |
| [`noir-detective-taste`](skills/noir-detective-taste/SKILL.md) | Investigation, deduction, and desk work | Papers, Please, Obra Dinn, Golden Idol, Disco Elysium |
| [`cozy-sim-story-taste`](skills/cozy-sim-story-taste/SKILL.md) | Cozy management sim with a story | Stardew Valley, Spiritfarer, Dave the Diver, Potion Craft |
| [`action-roguelite-story-taste`](skills/action-roguelite-story-taste/SKILL.md) | Action roguelite and metroidvania with a story | Hades, Hollow Knight, Nine Sols, Katana ZERO |
| [`psychological-horror-taste`](skills/psychological-horror-taste/SKILL.md) | Psychological horror and survival | Signalis, Silent Hill 2, SOMA, Darkwood |

<p align="center">
  <img src="assets/dead-vs-alive.png" alt="Four lines of dialogue from four genres. In each row the dead version is struck out, with the living version next to it.">
</p>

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

## Does it work?

The same request went to the same small model twice: once plain, once with this repository. Then one bot that presses random buttons played all six games for a minute, and the report counted what it found.

| | Without: serious / other | With: serious / other |
| --- | --- | --- |
| Action roguelite | 3 / 3 | 0 / 1 |
| Cozy tea shop | 0 / 6 | 1 / 2 |
| Horror at the pool | 2 / 4 | 1 / 2 |

Two faults of the left column were false alarms, a clock and a meter behind the title page, and are not counted. A second bot, written for each game by the model that made it, played the three games on the right to their end in 9 of 9 runs.

What this does not prove:

- **That the games are fun.** No person has played them yet. Test yours on [real people](skills/game-director/references/people.md).
- **That you get the length you asked for.** By the estimate of the report, the tea shop takes the four minutes of its request. The horror game takes one and a half instead of four, and the action game five or more instead of three.
- **Anything about games it has never seen.** The skill was tuned on earlier tries at these same three requests, and the faults are counted by its own tool.
- **That a strong model needs it for the looks.** Claude Opus at high effort made finished, handsome games from these requests without any skill. There the report still found faults the model had missed, and that is what the skill is for.

The tools were made on Windows, and the same checks run on Linux with every change. Nobody has tried them on a Mac yet.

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
skills/game-director/
  SKILL.md                 how to make, play and judge a game, step by step
  references/              the kit, the bot, the critic's questions, fixes, real players, release
  scripts/
    playtest.py            plays a Godot project, photographs it, writes the report
    add_kit.py             starts a project or adds the kit to one
    make_sounds.py         effects, loops and music from code
    read_lines.py          every text of a game, and the lines that read as written by a machine
  kit/                     the GDScript that ends up in your game
skills/<genre>-taste/
  SKILL.md                 routing table: task -> entry numbers
  TASTE_GATE.md            instant rejects, ten questions, text and clarity checks
  references/              five pillar files, sources, and ar/ with the same files in Arabic
scripts/validate_skills.py
tests/                     two small games that check the tools
```

`python scripts/validate_skills.py` checks the structure: 30 entries per pillar with all seven sections, valid links and entry numbers, registered sources, and the same links in both languages. It uses the standard library only and does not grade the writing. `python tests/test_tools.py` plays two small games with the tools: one with a planted fault of every kind, which must all be found, and one made with the kit, which must come through clean.

## Contributing

Found a dead link, a source that does not say what an entry claims, or a wrong detail about a game? [Open an issue](https://github.com/ds1s1s1/game-taste-skills/issues/new/choose) with the entry number. Read [CONTRIBUTING.md](CONTRIBUTING.md) before sending a change.

## License

[MIT](LICENSE). Game titles belong to their owners and are mentioned for commentary. The images use [IBM Plex](https://github.com/IBM/plex), [Reenie Beanie](https://fonts.google.com/specimen/Reenie+Beanie), and [Aref Ruqaa](https://github.com/aliftype/aref-ruqaa), all under the SIL Open Font License. So are the seven fonts of the kit; the license of each one lies next to it.
