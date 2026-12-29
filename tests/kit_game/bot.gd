extends Bot


func play() -> void:
	await wait(3.0)
	if not says("flood") and not says("shut"):
		return fail("no dialogue on the screen")
	while get_node("/root/Talk").busy:
		if says("must not show"):
			return fail("a line showed although its condition is false")
		await tap("ui_accept")
		await wait(0.8)
	for i in 10:
		await tap("attack")
		await wait(0.35)
	for i in 3:
		await tap("dash")
		await wait(0.4)
	if not await walk(find("Player"), Vector2(1300, 420), ["move_left", "move_right", "move_up", "move_down"]):
		return fail("the hero did not get across the room")
	await tap("pause")
	await wait(0.4)
	if not get_tree().paused:
		return fail("the pause key did not open the pause menu")
	shot("the pause menu")
	await tap("ui_down")
	await tap("ui_left")
	await tap("ui_cancel")
	await wait(0.5)
	if get_tree().paused or absf(Engine.time_scale - 1.0) > 0.01:
		return fail("the game did not go on after the pause")
	done("every part was used")
