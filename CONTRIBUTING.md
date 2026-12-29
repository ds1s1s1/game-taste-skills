# Contributing

[العربية](CONTRIBUTING.ar.md)

## Fix a source or an example

This is the most useful kind of contribution. Open an issue with the skill name, the entry number (for example `03: 23`), what is wrong, and the right link if you have it.

## Change an entry

- The count is fixed at 30 entries per pillar. If you have something stronger than an existing entry, propose replacing it and say why.
- Keep the seven sections, their order, and their headings.
- Credit a source only with what you read in it yourself. Write what you know from playing as an observation, with no name attached.
- Quote only the original words. If you are translating, paraphrase without quote marks.
- Add any new link to `00_sources_and_benchmarks.md` in the same skill.
- The Arabic edition in `references/ar/` uses the same numbers and the same links. If you do not write Arabic, change the English and say so in the pull request.
- Read the "Alive" line aloud. If nobody would say it that way, rewrite it.

Then run the check. It must end with `ALL VALIDATIONS PASSED`:

```bash
python scripts/validate_skills.py
```

## Report a fault in the tools

Open an issue with the command, your system, the Godot version, and `game.log` from the folder of the playtest. If the report blamed a game for something it did not do, add the picture it means: a false alarm is a bug.

## Change a tool or the kit

- Python 3.9, Godot 4.4, Windows, Linux and macOS. The playtest needs nothing but the standard library.
- Never write over a file of the user's game, and never touch their saves, screen, or mouse.
- A new finding needs a planted fault in `tests/broken_game` that it catches, and must stay quiet about `tests/kit_game`.

```bash
python tests/test_tools.py
```
