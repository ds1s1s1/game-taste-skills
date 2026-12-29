extends Node
# Base player. Write your own on top of it:
#   extends Bot
#   func play():
#       await wait(1.0)
#       await click_text("Start")
#       await until(func(): return find("Player") != null)
#       ...
#       done("reached the ending")
# playtest.py puts this file in the place of the word Bot.
# Times are in seconds of play and ignore the game's own slow motion.

var probe


func play() -> void:
	pass


# ---- time ----

func now() -> float:
	return probe.t


func wait(seconds: float) -> void:
	var end: float = probe.t + seconds
	while probe.t < end:
		await get_tree().process_frame


# waits until the test is true; returns false when it took too long
func until(test: Callable, limit := 30.0) -> bool:
	var end: float = probe.t + limit
	while probe.t < end:
		if test.call():
			return true
		await get_tree().process_frame
	note("waited %d s in vain" % limit)
	return false


# ---- input ----

func hold(action: String) -> void:
	if not Input.is_action_pressed(action):
		probe.press(action, true)


func let_go(action := "") -> void:
	for a in ([action] if action else InputMap.get_actions()):
		if Input.is_action_pressed(a):
			probe.press(a, false)


func tap(action: String, seconds := 0.08) -> void:
	probe.press(action, true)
	await wait(seconds)
	probe.press(action, false)


# the pointer, in screen coordinates of the game's viewport
func aim(at: Vector2) -> void:
	probe.point(at)


func aim_at(node: Node) -> void:
	aim(on_screen(node))


# turns the view in a game that captures the mouse, in pixels of mouse movement
func look(by: Vector2, seconds := 0.3) -> void:
	var steps := maxi(1, int(seconds * 60.0))
	for i in steps:
		probe.look(by / steps)
		await get_tree().process_frame


func click(at: Vector2, seconds := 0.08) -> void:
	probe.point(at)
	await wait(0.05)
	probe.click(at, true)
	await wait(seconds)
	probe.click(at, false)


func click_on(node: Node) -> void:
	await click(on_screen(node))


# clicks the first visible button whose text contains this
func click_text(part: String) -> bool:
	for b in buttons():
		if part.to_lower() in String(b.text).to_lower():
			await click_on(b)
			return true
	note("no button says '%s'" % part)
	return false


# holds left, right, up, down so that `who` walks to `where`; true when it arrives
func walk(who: Node2D, where: Vector2, keys: Array, near := 24.0, limit := 8.0) -> bool:
	var end: float = probe.t + limit
	while probe.t < end and is_instance_valid(who):
		var d := where - who.global_position
		if d.length() <= near:
			break
		for i in 4:
			var want: bool = [d.x < -near * 0.5, d.x > near * 0.5, d.y < -near * 0.5, d.y > near * 0.5][i]
			if keys.size() > i and keys[i]:
				if want:
					hold(keys[i])
				else:
					let_go(keys[i])
		await get_tree().process_frame
	for k in keys:
		if k:
			let_go(k)
	return is_instance_valid(who) and who.global_position.distance_to(where) <= near * 1.5


# ---- looking ----

# a node by name, class_name or group
func find(what: String) -> Node:
	var all := find_all(what)
	return all[0] if all.size() > 0 else null


func find_all(what: String) -> Array:
	var found := get_tree().get_nodes_in_group(what)
	if found.is_empty():
		for n in _below(get_tree().root):
			if String(n.name) == what or (n.get_script() and String(n.get_script().get_global_name()) == what):
				found.append(n)
	return found


func buttons() -> Array:
	return _below(get_tree().root).filter(func(n): return n is BaseButton and n.is_visible_in_tree() and not n.disabled and "text" in n)


# every text the player can read right now
func reading() -> Array:
	return probe._text_nodes(get_tree().root).map(func(c): return probe._text_of(c))


func says(part: String) -> bool:
	return reading().any(func(s): return part.to_lower() in s.to_lower())


func on_screen(node: Node) -> Vector2:
	if node is Control:
		return node.get_global_transform_with_canvas() * (node.size / 2.0)
	if node is Node3D:
		var cam := get_viewport().get_camera_3d()
		return cam.unproject_position(node.global_position) if cam else Vector2.ZERO
	return node.get_global_transform_with_canvas().origin


func _below(n: Node, found: Array = []) -> Array:
	for c in n.get_children():
		if c != self:
			found.append(c)
			_below(c, found)
	return found


# ---- reporting ----

func shot(why: String) -> void:
	probe.want_shot(why)


func note(what: String) -> void:
	probe.marks.append({"t": snappedf(probe.t, 0.01), "k": "note", "w": what})


func done(what := "finished the game") -> void:
	probe.marks.append({"t": snappedf(probe.t, 0.01), "k": "win", "w": what})
	shot(what)


func fail(what: String) -> void:
	probe.marks.append({"t": snappedf(probe.t, 0.01), "k": "fail", "w": what})
	shot(what)
