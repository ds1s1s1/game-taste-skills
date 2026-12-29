# From a finding to a fix

The report names a fault. This is the first thing to try. Numbers are starting points: change them until it feels right, then stop.

| The report says | Usually the cause | First fix |
| :--- | :--- | :--- |
| Errors while playing | A node was used after it was freed; a scene change during a signal | Fix all of them before anything else. A game that logs errors breaks on someone else's computer |
| The bot could not go on, never reached its end | Often the game, not the bot: a door that opens too early, an enemy outside the wall, a prompt nobody sees | Look at the last picture. If a person would be stuck too, fix the game |
| Buttons that nothing answers | The action only works in one state | `Feel.refuse(node)` in every "not now" branch; a cooldown is shown on the hero, not in a corner |
| Buttons without a sound | Menus and refusals were forgotten | `Sound.play("ui_ok")`, `"ui_move"`, `"refuse"` |
| Hits land softly | One effect instead of an answer | `Feel.hit(target, power, direction)`. Power 0.3 for a jab, 0.6 for a heavy blow, 1.0 once or twice in the whole run. Then push the target 20 to 60 pixels |
| The game is silent, few different sounds | Sound was left for later | `add_kit.py --sounds ...`; first the verb, then what is hit, then the place, music last |
| The sound distorts, hits drown | Everything at 0 dB | Music at -14, place at -18, hits at -4, a limiter on the master bus. `Sound.duck()` when it matters |
| The sound never rests | Music from the first second to the last | Take it away before the big moment: `Sound.hush(1.5)`. Let one scene have only its room tone |
| Stretches where nothing is asked | Walking, waiting for a tween, a text that explains | Shorten by half first. Then give the way something to do or to notice |
| Flat rhythm | Each room has the same job | One room with a single strong enemy, one with none, one with a clock. Make the quiet before the end longer than you dare |
| Text too small, hard to see | Sizes that suit an editor window | 26 or more at 1080p for reading, 20 for labels. A dark plate behind words that lie on the picture |
| An empty box on the screen | `text = ""` leaves the plate standing | `label.visible = text != ""` wherever the text is set |
| Text cut off | Fixed sizes; a longer language | Containers, `autowrap_mode`, `custom_minimum_size`, and one test with `--language ar` or `de` |
| Text leaves too early | A timer that is the same for all lines | `Talk` waits for a press. Without it: 0.24 seconds per word plus 0.4 |
| Engine's default font | Nobody chose | One font for reading, at most one for titles. `add_kit.py --font` has seven, all free to ship |
| Default gray, one flat color, no light and dark | The place was never made | See "A place in an hour" |
| Most of the screen is black | Darkness instead of light | Horror needs an edge that can be read: a rim, a window, a wet floor. Raise the ambient light until you see the walls, then lower it until you are not sure |
| The picture is too dark | Dark colors under a dark light: they multiply | Give floor and walls the colors they have by day and let `Stage.dark` make the night. Then stronger lights where the player looks. Last, the whole picture: `Look.set_to({"exposure": 1.4})` |
| Player is a dot, every picture is the same | The whole map on one screen, a camera that never moves | `Look.follow(hero, 1.6, area)` and a place two or three screens wide. Then give each part of it its own light |
| The place is bare | A few things on a floor many times their size | Shrink the place to what the screen shows and furnish it in groups ([kit.md](./kit.md#stage-a-place-without-an-artist)), or bring the camera in. More floor is not more world |
| Player is a plain shape | The shape from the first day stayed | Hide the old `_draw`, add a `Figure` as a child, and give each kind of enemy its own build, head and height. Collision and speed stay as they are |
| It opens with a page of text | Fear that nobody will understand | Cut it to one line. Put the first key next to the first thing it is for, and take it away once it was pressed |
| Too short, too long | The middle was never written, or everything was kept | Go back to the curve in `TASTE.md`: which piece of 20 to 30 seconds is missing, or does the same job twice? |
| Player gets lost, enemies are hard to see | Figures and floor share a value | The hero is the lightest or the darkest thing on the screen, all the time. Then an outline, then a pool of light. Enemies: a lighter `ink`, eyes that glow, a small light of their own in the color of danger |
| Too many colors | Every object got its own | Three colors with a job. Everything else is a shade of the place |
| Too heavy, nodes pile up | Searching the tree in `_process`; bullets that are never freed | Look with the profiler, free what leaves the screen |

## A place in an hour, without an artist

`Stage` in the kit does steps 1 to 5 in 2D. What it cannot do for you is choose.

1. Choose the light first: one source, its color, and the side it comes from. Darken everything (`CanvasModulate` in 2D, ambient light in 3D), then add that light.
2. Floor: a noise texture or a shader with two close shades, big stains, and a border where it meets the wall. Never a plain color, never a grid.
3. Three layers: something dark and out of focus in front, the stage, something pale behind. Move them at different speeds.
4. Five things that somebody left there. They say what happened in this place, and give the player something to hide behind or break.
5. Something that moves all the time and slowly: dust, steam, reeds, a sign.
6. `Look.grade(shadows, lights)` and a little vignette last. It binds the whole. It does not rescue it.

Characters without an artist: `Figure` in the kit. If you draw your own: a silhouette that is told apart as a black shape, two parts that move against each other (body and head, cloth and arm), a blink. Draw with polygons and one line of uneven width, or a small sheet of pixels made by a script. Keep one method for the whole game.

## It works, but it is dull

The hard case, because no number shows it. Ask in this order:

1. **Is there a choice?** Two good options whose price can be seen. If one is always right, delete the other or make it costly.
2. **Is there a risk the player takes on purpose?** Something near the danger that is worth it: a longer combo, one more customer, one more look behind the curtain.
3. **Does the game notice?** Say back what the player did: a line, a scar on the place, an enemy who learned.
4. **Does it change its mind?** Around the middle, a rule the player trusted stops being true.
5. **Is it too long?** Take out a third and play again. It is nearly always better.
