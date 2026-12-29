# The bot that plays your game

It proves that the game can be finished, and it takes the pictures you need for the round. Save it as `<project>/.taste/bot.gd` (Godot ignores that folder) and run:

```bash
python D/scripts/playtest.py <project> --bot <project>/.taste/bot.gd --seconds 300
python D/scripts/playtest.py <project> --bot <project>/.taste/bot.gd --seconds 300 --runs 3
```

`--seconds` is only the limit; the run ends when `play()` returns. The game runs faster than real time and with its own empty save folder.

```gdscript
extends Bot

func play() -> void:
	await wait(1.0)
	shot("the first picture")
	await tap("ui_accept")
	await until(func(): return find("Player") != null)
	while not says("You made it"):
		var me := find("Player")
		var foes := find_all("enemies")
		if me == null or says("You died"):
			return fail("died")
		if foes.is_empty():
			var door := find("Door")
			if door:
				await walk(me, door.global_position, ["move_left", "move_right", "move_up", "move_down"])
			await wait(0.2)
			continue
		foes.sort_custom(func(a, b): return me.global_position.distance_to(a.global_position) < me.global_position.distance_to(b.global_position))
		if me.global_position.distance_to(foes[0].global_position) > 70.0:
			await walk(me, foes[0].global_position, ["move_left", "move_right", "move_up", "move_down"], 60.0, 0.4)
		else:
			await tap("attack")
			await wait(0.25)
	shot("the last picture")
	done("reached the ending")
```

| Call | What it does |
| :--- | :--- |
| `await wait(1.5)` · `await until(test, 30)` | Time of play. `until` returns false and leaves a note when it waited in vain |
| `await tap("jump")` · `hold("run")` · `let_go()` | Real input events, by the names in the InputMap |
| `aim(point)` · `aim_at(node)` · `await click(point)` · `await click_on(node)` · `await click_text("Start")` | The pointer |
| `await look(Vector2(300, 0))` | Turns the view in a game that captures the mouse (3D) |
| `await walk(who, where, [left, right, up, down], near, limit)` | Holds the right keys until it is `near` pixels away, for `limit` seconds at most (2D) |
| `find("Player")` · `find_all("enemies")` | By node name, class name or group. The things of `Stage` are called after their kind (`Kettle`, `Door`): give your own nodes other names |
| `reading()` · `says("part of a text")` · `buttons()` | What the player can read and press now. `says` finds the words anywhere on the screen, so give it a phrase that stands in one place only. It reads `Label`, `RichTextLabel` and buttons: words painted with `draw_string()` stay invisible to the bot and to the report |
| `shot("why")` · `note("...")` · `done("...")` · `fail("...")` | Pictures and words for the report |

People talk slowly and bots read fast. Press on like a person would, and the length of the run means something:

```gdscript
func listen() -> void:                       # goes through a dialogue of Talk
	await wait(0.5)                              # it often starts a moment after the press
	while get_node("/root/Talk").busy:
		await wait(1.2)
		if buttons().size() > 0:
			await click_on(buttons().pick_random())   # or choose: await click_text("Ask about the letter")
		else:
			await tap("ui_accept")
```

Rules:
- **It presses buttons, it does not call the game.** A bot that calls `enemy.die()` proves nothing.
- **It plays like a person**, not like a perfect one. Wait 0.2 seconds before you react, miss sometimes with `randf()`. If a careless bot wins every time, there is no fight.
- **It knows nothing the player cannot see.** If it has to read a variable to know what to do next, the game does not show it.
- What the player sees, the bot may read: a red ring on the floor is `enemy.state == "wind_up"`. Then it steps aside, as a person would.
- **It dies all the time?** Find out first whether the run can be finished at all: fill the hero's health up every second in the bot, `note("helped")`, and play to the end. Then take the help away. If a bot that steps aside and strikes back still loses three times out of three, the game is too hard for its first minute: fewer enemies, a longer warning.
- Three seeds of a long game take minutes. Start them in the background and go on working.
- Take a `shot()` at each moment you promised in `TASTE.md`.
- Games that follow the real clock or the end of a sound need `--realtime`.
- `--bot idle` does nothing at all. Use it for the first scene: does the game invite you to play, or just wait?
