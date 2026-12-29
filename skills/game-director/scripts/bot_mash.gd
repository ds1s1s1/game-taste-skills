extends "bot.gd"
# Knows nothing about the game: clicks buttons, holds directions, tries every action. Good for a first look and for crashes.

func play() -> void:
	await wait(1.5)
	var actions := InputMap.get_actions().filter(func(a): return not String(a).begins_with("ui_") and not String(a).to_lower() in ["pause", "menu", "quit", "exit", "back", "cancel"])
	var quits := RegEx.create_from_string("(?i)quit|exit|خروج")
	var last := ""
	while true:
		var b := buttons().filter(func(x): return quits.search(x.text) == null)
		if b.size() > 0 and randf() < 0.6:
			await click_on(b.pick_random())
			await wait(0.6)
		elif actions.is_empty() or randf() < 0.25:
			await tap(["ui_accept", "ui_accept", "ui_accept", "ui_left", "ui_right", "ui_up", "ui_down"].pick_random())  # most dialogues wait for it
			await wait(0.4)
		else:
			var held = actions.pick_random()
			hold(held)
			for i in randi_range(1, 4):
				last = actions.pick_random()
				if last != held:
					await tap(last, randf_range(0.05, 0.25))
				await wait(randf_range(0.1, 0.5))
			let_go(held)
		if randf() < 0.3:
			aim(Vector2(randf(), randf()) * get_viewport().get_visible_rect().size)
