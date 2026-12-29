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
