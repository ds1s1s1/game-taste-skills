extends Bot


func play() -> void:
	await wait(1.0)
	await walk(find("Player"), Vector2(480, 400), ["move_left", "move_right"])
	for i in 12:
		await tap("attack")
		await wait(0.4)
	for i in 4:
		await tap("dance")
		await wait(0.3)
	aim_at(find("Dummy"))
	await wait(0.3)
	if get_viewport().get_mouse_position().distance_to(on_screen(find("Dummy"))) > 3.0:
		return fail("the pointer is not where the bot put it")
	await wait(14.0)
	done("hit the dummy 12 times")
