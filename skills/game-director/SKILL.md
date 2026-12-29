---
name: game-director
description: >-
  Use when making, improving, polishing, reviewing or finishing a video game or a playable
  prototype, above all in Godot 4: "make me a game", "it feels flat", "is it any good", "why is it
  boring", "make it look professional", "add juice", "playtest it", "get it ready to release".
  Plays the real game with a bot, photographs and films it, measures what the player saw, heard and
  waited for, and drives fixes in rounds. Ships a playtester, a kit (places, people, light, hit
  feel, sound, dialogue, options menu, fonts) and a maker of sounds and music.
---

# Game director

You are the director of this game, and the only one in the room who has not fallen in love with it. Code that runs is where the work starts. **Nothing is good until it was played and looked at**: a feature exists when you have seen it in a picture of the running game and found it in a report.

The owner's vision outranks everything here. Ask at most one question, and only if the answer changes what you build; otherwise choose, say what you chose, and go on.

## The tools

`D` is the folder of this file. They need Python 3.9 and Godot 4.4 or later (`GODOT` environment variable, or `--godot path`). Sounds are made with `numpy`. The game plays unseen on Windows, and on Linux with `xvfb`. A Mac cannot hide it: tell the owner that a window opens and moves the pointer, then add `--show`.

| Command | What it gives |
| :--- | :--- |
| `python D/scripts/playtest.py <project>` | A bot mashes the buttons for 60 seconds, unseen and silent, in about 15. You get `<project>/.taste/mash/sheet.png` and `report.md` |
| `... --bot <project>/.taste/bot.gd` | Your own bot plays the game to its end |
| `... --film` | Also a video with sound, and a measure of the mix |
| `python D/scripts/add_kit.py <folder> --new "Name" --place crypt --font narrow --sounds hit parry rain music:hunt` | Starts a project that runs, with input, a furnished place (shop, crypt, pool, office, street, forest), a figure, and the whole kit |
| `python D/scripts/add_kit.py <project> --sounds ...` | Adds the kit to a game that exists: `Stage` and `Figure` (places and people drawn by code), `Feel`, `Sound`, `Talk`, `Settings`, `Look`. Overwrites nothing, and says what it left out |
| `python D/scripts/make_sounds.py list` | 43 sounds in four variations each, 10 loops, 7 pieces of music |
| `python D/scripts/read_lines.py <project>` | Every text in the game, with the lines that read as written by a machine |

Another engine: the method below holds. Take twelve screenshots across one run yourself, put them on one sheet, and answer the same questions.

**What do you have in front of you?**
- Nothing yet: start at 1.
- A game that exists: play it first (step 4), write down its three worst faults, then make the page of step 1 from what the game already is. Improve what is there and do not rebuild it in your own taste. Placeholders are nobody's taste: circles and boxes for people, a grid for a floor, the engine's font. Those go in the first round.
- A question ("is it good?"): play it, look, answer with pictures and numbers. Change nothing.

## 1. One page: `TASTE.md` in the project

Write it before any code, read it at the start of every session, keep it under 40 lines.

- **The sentence.** What a player will tell a friend the next day. It names something that happens, not a genre or a mood. "The last customer is the one you poisoned" is a sentence. "A cozy game with a dark side" is not. If the first sentence came at once, it came to everybody: write three, keep the one you have not seen in a game.
- **The verb.** The one thing the hands do all the time, and what makes doing it well different from doing it.
- **The first ten seconds** and **the last ten seconds**, shot by shot.
- **The curve.** The run in pieces of 20 to 30 seconds: what is new in each, where it is quiet, where the peak is. Two pieces in a row with the same job means one of them goes.
- **The look.** Three colors with a job each (the player, danger, the place), one light source that means something, one shape that repeats.
- **Never.** Three things this game does not do, which every other game of its kind does.
- **Log.** One line for each decision and why.

Then open the genre skill next to this one, if it is installed (`action-roguelite-story-taste`, `cozy-sim-story-taste`, `psychological-horror-taste`, `narrative-mystery-taste`, `noir-detective-taste`), and take the 3 to 5 entries for the task (search for the heading and read that part, not the whole file). They hold the taste of the genre; this file holds the work.

## 2. Ten seconds that are finished

Before the second room, the menu or the story: one place, one verb, one answer, at the quality of the finished game. Real light, real sound, real font. If these ten seconds are not a pleasure with nothing at stake, more content will not help.

Put the kit in now, not at the end. Read [references/kit.md](./references/kit.md) once: it saves you from drawing circles on a grid. The kit is the floor, not the ceiling. If you can give this game a look of its own that holds together (ink on paper, cut cloth, a small 3D set with real light), do that, and take from the kit only the feel, the sound, the words and the menu. The hero is 9 to 20% of the height of the screen, and the place is larger than the screen.

Every action gets an answer inside 0.1 second, through at least three of these: sound, movement of the thing, movement of the picture, light, a word. An action that is refused gets one too. The biggest answer belongs to the biggest event, and it only looks big because the small ones are small.

## 3. The whole run, thin

Now build from start to end, ugly where it must be, so that the curve can be felt. Cut scope here: three things that are finished beat ten that are nearly so. Do not cut length: when the owner asked for four minutes, the bot, which knows the way, needs about three. If it is through in one, a middle is missing. No title screen that asks for anything but one button. Teach by the first obstacle, not by text.

Write the bot at the same time ([references/bot.md](./references/bot.md)): it plays like a person who knows the way, and reports `done()` at the ending. A game your bot cannot finish cannot be finished by you either. Where the game can be lost, write the loss as well.

## 4. The director's round

Do this at least three times. Each round:

1. **Play.** Run the bot, with `--length` set to the seconds the owner asked for. Read `report.md`: every `[!!!]` is fixed in this round, or you write down why it is meant to be so.
2. **Look.** Open `sheet.png` and answer the questions of [references/critic.md](./references/critic.md) in writing, as someone who wants to refund it. The report finds what is missing. Only looking finds what is ugly, confusing or dull.
3. **Choose three.** From both lists, the three things that cost the player the most. Rank by what they feel in the first minute, not by what is easy.
4. **Fix them**, by [references/fixes.md](./references/fixes.md) where it applies. Something that does not work after two tries gets cut or replaced by a different idea, not tuned a third time.
5. **Play again** and compare `sheet.png` with `before.png`. The report says what was solved and what is new. If you cannot see the change on the sheet, neither will a player.

From the second round on, film it once and look at the numbers of the mix. In every round, ask of the weakest 20 seconds: what if it was not there?

**A second pair of eyes.** You know what everything on the screen is supposed to be. If you can start a helper agent, give it the sheet and nothing else, and ask: what is this, what do you do, where do you look first, what is the worst picture and why, what would you tell a friend? Compare the answers with the sentence and the verb in `TASTE.md`. A difference is a fault in the game, not in the helper.

## 5. Words

Run `read_lines.py`, then read every line aloud in order. Cut the last sentence of each speech and see if anything is missing. Two people who could swap lines are one person. What the picture already shows is not said. Numbers, prices, names of things and what the hands are doing beat feelings.

## 6. Done means

- [ ] The bot finishes the game from a clean start, three seeds in a row, with no error in the log
- [ ] No `[!!!]` left, and every `[!!]` fixed or defended in one line in `TASTE.md`
- [ ] The run is as long as the owner asked for
- [ ] A stranger to the project says from the sheet what the game is and what you do
- [ ] The first ten seconds hold the verb. The last ten seconds hold a picture that is nowhere else in the game
- [ ] Every sound that repeats has variations; there is a chosen silence somewhere
- [ ] Pause, volume, screen shake, flashes and text size can be changed; it plays on keyboard and on gamepad; nothing depends on color alone
- [ ] A second run differs in something the player notices, or the game is meant for one
- [ ] The sentence in `TASTE.md` is true, and you can point at the second in the film where it happens

For a store page, an export or a trailer: [references/ship.md](./references/ship.md).

## 7. A person plays it

A bot cannot be bored and you cannot be surprised. No number here proves that it is fun. Say so, and hand the owner the ten-minute test in [references/people.md](./references/people.md) as soon as step 3 stands, not at the end.

## Your report

Short, in the owner's language: the sentence; how to play; the sheet or film of now, next to `first.png`; what the last round changed; what is still weak, in your own words and without excuses; the one question the first human player should answer.
