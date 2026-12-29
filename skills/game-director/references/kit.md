# The kit

```bash
python D/scripts/add_kit.py <folder> --new "Lamplight" --place shop --font round --sounds pour cup spoon shop_bell rain music:cozy
python D/scripts/add_kit.py <project> --sounds hit parry
```

`--new` starts a project that already runs: a window, the actions `move_left move_right move_up move_down use attack dash pause` for keyboard, mouse and gamepad, and a furnished, lit place with one figure to walk around. `--place` is one of `shop`, `crypt`, `pool`, `office`, `street` (snow), `forest`; none of them is your game, so take the nearest and change its colors and things. Look at its `main.gd` first: it is the shortest example of the whole kit. Take the actions out that your game does not use, or the report calls them dead buttons.

Without `--new` it adds the kit to a game that exists: scripts in `res://kit/` as autoloads, the font of the whole game, sounds in `res://audio/`. Nothing in the project is overwritten, so run it again when you need more. The scripts belong to the project from then on: change them.

Fonts: `book` stories and letters, `narrow` action, `round` cozy, `pixel`, `typewriter` files and noir, `hand` notes, `plain` menus and Arabic. All are under the Open Font License; keep the license file next to the font.

## Stage: a place without an artist

2D. The floor is seen from above and people and things stand up on it, so it suits an arena, a dungeon, a room and a street alike. For a side view use `wall()` and `thing()` without a floor. Everything is drawn by code, takes light, and stands on its feet.

```gdscript
Stage.ink = Color("1a1020"); Stage.line = 2.5      # one line for the whole game; 0 looks like cut paper
Stage.dark(self, Color("7a80a4"))                  # first: lights only show in the dark. It multiplies, so floors and walls get their colors of the day
var room := Stage.room(self, Rect2(0, 0, 880, 400), {"floor": "tiles", "wall": "brick", "colors": [dark_floor, light_floor, wall]})
Stage.thing(room, "counter", Vector2(420, 70), {"wide": 210, "color": Color("7a4a32"), "second": Color("c99a62")})
Stage.thing(room, "cup", Vector2(440, 71), {"lift": 76})          # lies on the counter
Stage.thing(room, "window", Vector2(600, 0), {"light": Color("7fa8ff"), "reach": 260})
Stage.light(room, Vector2(700, 200), Color("ffb454"), 320, {"flicker": 0.2, "shadows": true})
Stage.air(self, Rect2(0, 0, 880, 400), "dust")
```

- `room()` gives a floor, four walls that stop you, and returns the node to put people and things under: whoever stands lower is in front. `ground()` and `wall()` build other shapes, and a street or a forest; `edge(room, Rect2(...))` keeps everybody inside where there are no walls. Walls and large things stop a body that moves with `move_and_slide()`; `{"solid": false}` lets it through. A body seen from above needs `motion_mode = CharacterBody2D.MOTION_MODE_FLOATING`, or it sticks to them.
- Surfaces: boards, tiles, stone, earth, grass, carpet, metal, water (it moves), brick, plaster, panel. `wear` from 0 to 1 is how old it is.
- Things: table, counter, crate, barrel, shelf, locker, bench, stool, bed, lamp, candle, plant, tree, bush, rock, pillar, sign, rug, window, door, fence, grave, puddle, grass, stove, kettle, cup, book, papers, bones, statue, banner. Options: `color second size wide lift solid light reach`.
- Air: dust, motes, rain, snow, steam, embers, leaves.
- What your game needs and the list does not have, draw in the same way: a `Node2D` with `_draw()`, feet at the origin, two tones, the same ink and line. `Stage.Thing` shows how.

**A place is as large as the screen shows, and furnished.** 880 x 400 with the camera at 1.35 puts all of it into every picture. A larger world is more places behind doors, not a larger floor: three things on 1400 pixels of boards look like nobody finished it. Put 12 to 18 things in, in groups: along the walls, around the spot where the work or the fight happens, one thing that is out of order and makes you ask why. Small things lie on large ones (`lift`). The way of the player stays free, and an arena keeps its middle empty and its edges full.

**Your colors, not the ones of the example.** A brown room with an orange lamp is what everybody builds. Take the three colors from `TASTE.md`.

## Figure: people and creatures

```gdscript
var body := Figure.make({"build": "coat", "head": "hat", "hold": "lantern", "main": Color("3d5a80"), "second": Color("ee9b4d"), "height": 96})
hero.add_child(body)                 # it walks when its parent moves, breathes when it stands, blinks, looks where it goes
body.act("swing", direction)         # swing stab lunge cast give hurt fall rise jump nod shake_head; can be awaited
body.mood = "afraid"; body.sit = true
Feel.hit(foe, 0.5, direction); foe_body.act("hurt", -direction)
```

`build`: coat robe slim round broad child beast ghost. `head`: bare hair long bun cap hat hood helmet horns lamp skull. `hold`: blade axe spear staff torch lantern cup tray book broom gun shield. Also `skin hair eyes ink line pace mood`. Two people must differ as black shapes: build, head and height, not only the color.

## Feel: the answer to an action

```gdscript
Feel.hit(enemy, 0.5, direction)        # frozen moment, shake, flash, squash, sparks, sound, rumble
Feel.hit(boss, 1.0, direction, "break")
Feel.refuse(self)                      # not now: a small shake and a dull click
Feel.squash(cup, 0.15)                 # a thing that was touched
Feel.burst(at, direction, 0.4, Color("7fb069"))   # give it the color of the material
Feel.pop("Parried", at)                # `at` is a global position, here and in burst
Feel.shake(0.3); Feel.freeze(0.06)
```

`hit` does everything except move the target. Do that yourself: 20 to 60 pixels away, fast out and slow to a stop. Not every contact is a hit: a power of 0.2 for a graze keeps the 0.8 big.

## Sound

```gdscript
Sound.play("slash", self)              # one of four variations, from where `self` stands
Sound.place("rain", "room")            # the sound of this place: one or two loop files, played together (make them: --sounds rain room)
Sound.music("hunt")                    # crossfade; Sound.music("") ends it
Sound.duck(3.0)                        # under an important line
Sound.hush(1.5)                        # silence, right before the biggest moment
```

A sound of your own replaces one of these when it has the same name: `res://audio/hit_1.wav`, `hit_2.wav`. A name without a file gives a warning in the log; add it with `add_kit.py --sounds`. The generated ones are good for blows, menus, bells, weather and machines. Paper, doors, footsteps, pouring and breath are stand-ins; say so to the owner, and record them with a phone when the game is worth it.

## Talk: dialogue with timing

```
(set night_one)
MIRA: You left the light on.
(wait 0.8)
YOU: I was up.
MIRA: At four? --
YOU: I said I was up.
- Ask about the letter -> letter
- Pour the tea -> tea
= letter
(do hide_letter)
MIRA: What letter.
-> end
= tea
MIRA: Two sugars. You remembered.
```

```gdscript
Talk.cast["MIRA"] = {"node": mira, "pitch": 1.25, "color": Color("e9c46a"), "pace": 0.9}
Talk.asked.connect(func(what): if what == "hide_letter": letter.hide())
var where := await Talk.say("res://talk/mira.txt")   # the last label it passed
```

`node` puts the words over that person's head; without it they stand at the bottom. A `(wait)` is a line too, often the best one. Give every speaker a `pace` and a `pitch` of their own.

## Settings: pause and options

It opens by itself with the action `pause`, Escape or Start, and works with keyboard, mouse and gamepad: volume, music, shake, flashes, text speed, text size, full screen. It is saved. It changes nothing until the player moves something in it. `Settings.can_pause = false` on a title screen. A game with a pause menu of its own does not need it: name the other parts with `--only`. `Settings.words["title"] = "..."` to translate.

## Look: the light over the picture

Nothing shows until the first call.

```gdscript
Look.grade(Color("14213d"), Color("ffd6a5"), 0.5)     # dark parts lean to blue, light parts to amber
Look.set_to({"vignette": 0.5, "saturation": 0.4}, 2.0)  # slide there in two seconds
await Look.go("res://rooms/2.tscn")                   # fade out, change, fade in
await Look.shut(0.4)                                  # the same in two halves, for a change of your own
await Look.open(0.6)
```

A whole look at once: `Look.style("tape")`. There are clean, dream, storybook, print, pixel, tape, noir, cold. Choose one early, then grade it in your own colors: it changes how every shape must be drawn. All values can be set one by one: `exposure glow pixels levels lines split wobble paper vignette grain contrast saturation strength`.

The camera: `Look.follow(hero, 1.6, Rect2(0, 0, 2400, 900))`. The place should be larger than the screen, so that there is something to find.

Change the grade when the story turns. It is the cheapest way to make the end look unlike the start.
