# From finished to out

## The build

- Export presets for each platform, with an icon and a version. Set the project's name, icon and boot splash: the engine's own logo at the start says "unfinished".
- Files the engine does not know (`*.txt` dialogue, `*.json`) must be in the filter of non-resource files, or the exported game opens without its words.
- Start the exported build itself, not the project, from an empty folder and with no save: title, first minute, pause, quit, start again.
- Try 1280x720, 1920x1080, ultrawide, and 1280x800 for the Steam Deck. The playtester takes `--size`.
- Unplug the gamepad in the middle of play. Switch to another window and back. Both should pause.
- On the web: the first click starts the sound; keep it under 50 MB.

## The film

`playtest.py --film` with your own bot gives you clean footage with sound.

```bash
ffmpeg -ss 41 -t 6 -i film.mp4 -vf "fps=20,scale=640:-1:flags=lanczos,split[a][b];[a]palettegen=max_colors=96[p];[b][p]paletteuse" moment.gif
```

- A trailer opens with the verb in the first two seconds. No logo, no text over black.
- 30 to 45 seconds. Each shot shows something the last one did not. The strangest picture is second to last; the title is last.
- One GIF for posts: 4 to 6 seconds, one action with its answer, readable at the width of a phone.

## The page

- **The picture:** one figure, one light, the title readable at 120 pixels wide.
- **The short text:** what I do, in which place, and what is odd about it. Two sentences, no adjectives about quality. "Serve tea until sunrise. One of tonight's guests died last week."
- **Five screenshots** that show five different things. The first is the one from question 8 of the critic.
- Say how long it is and what it plays on. Name the fonts, sounds and tools you used, and say it when pictures, sounds or words were made with AI: stores such as Steam ask for that.

## Leave out until somebody asks

Achievements, a level editor, a skin shop, online scores, a second mode. Ship the small thing that is finished.
