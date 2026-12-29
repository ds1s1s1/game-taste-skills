# Looking at the sheet

Open `sheet.png` once per round and answer in writing. A yes or no is not an answer: name the picture by its time, and say what you see. If three of your answers are praise, you are looking at your intentions, not at the game.

The bands on top show the run as time: movement and light, then every press, sound, hit, burst, camera jolt, frozen moment and text. Read them like music. Where is it empty? Where does everything sound at once? Does the end look different from the middle?

## Every picture

1. **Cover the corner texts. What is this place?** A flat field, a gradient or a grid is no place. It needs a floor, something close, something far, and a light that comes from somewhere.
2. **Where does the eye land first?** It has to be the player, the danger or the choice. If it is the interface or an empty middle, the picture is about nothing.
3. **How big are the things that matter?** In most prototypes the player is a dot in an empty field, and the whole map fits on one screen. One hero wants 9 to 20% of the height. Move the camera in before you add detail.
4. **Is it still circles, squares and capsules?** Shapes are fine when they are a style: an outline, a way of moving, one material. A plain circle with a face is a placeholder.
5. **Squint.** Two or three clear masses of light and dark should be left. One gray mush means no light was ever set.
6. **Do the words belong to this world?** Their size, their edge, the frame they sit in. Text in the corner with no margin is the look of a debug build.

## Between the pictures

7. **Put the first, the middle and the last one next to each other.** Could you tell their order without the time below them? If not, nothing happened in this game.
8. **Which picture would go on the store page?** There must be one. Build toward it.
9. **Which one is the worst?** That one is the next hour of work.
10. **What do you know at the end that you did not know at the start?** A trick of the hands, a fact, a face.

## In a film

Watch the first ten seconds and the biggest moment. With ffmpeg, six frames in a row show how a hit really moves:

```bash
ffmpeg -v error -ss 12.0 -i film.mp4 -frames:v 1 -vf "fps=20,scale=480:-1,tile=3x2" hit.png
```

- Does the blow have a wind-up, a contact and a follow-through, or does the thing just change place?
- Does the thing that was hit show it, or only the interface?
- Does anything move when nobody does anything? Grass, breath, dust, a flame: a still picture reads as a stopped program.

## Then rank

Write three lines, the most expensive first: **what the player feels, at which second, and the one change that fixes it.** "Improve the visuals" is not a line. "At 0 to 40 s I am a 20 pixel dot on a purple rectangle; bring the camera to 2x and give the room a wet floor with one lamp" is.
