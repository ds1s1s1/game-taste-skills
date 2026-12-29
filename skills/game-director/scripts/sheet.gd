extends SceneTree
# Draws one picture of a whole playtest: a timeline on top, moments below.

const W := 1640
const PAD := 20
const ROWS := [["press", Color("e8e4d8")], ["sound", Color("6fb7e9")], ["damage", Color("ff6b57")], ["particles", Color("ffb84d")], ["camera", Color("c792ea")], ["slow", Color("7ee0a1")], ["text", Color("9aa5b1")], ["scene", Color("ffffff")]]


func _initialize() -> void:
	var dir: String = OS.get_cmdline_user_args()[0]
	var data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(dir.path_join("data.json")))
	var picks: Array = data.picks
	var rows := ceili(picks.size() / 4.0)
	var cell := (W - PAD * 5) / 4.0
	var tall: float = cell * float(data.size[1]) / float(data.size[0])
	var view := SubViewport.new()
	view.size = Vector2i(W, int(330 + rows * (tall + 44)))
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(view)
	var page := Page.new()
	page.data = data
	page.cell = Vector2(cell, tall)
	for p in picks:
		var img := Image.load_from_file(dir.path_join("shots").path_join(p.file))
		img.generate_mipmaps()
		page.pictures.append(ImageTexture.create_from_image(img))
	page.size = view.size
	view.add_child(page)
	for i in 4:
		await process_frame
	view.get_texture().get_image().save_png(dir.path_join("sheet.png"))
	quit()


class Page extends Control:
	var data: Dictionary
	var cell: Vector2
	var pictures: Array = []

	func _draw() -> void:
		var font := ThemeDB.fallback_font
		var ink := Color("e8e4d8")
		var soft := Color("8d949c")
		draw_rect(Rect2(Vector2.ZERO, size), Color("14171a"))
		draw_string(font, Vector2(PAD, 34), "%s   %.0f s   %s" % [data.name, data.seconds, data.ended], HORIZONTAL_ALIGNMENT_LEFT, -1, 22, ink)
		var left := 110.0
		var wide := W - left - PAD
		var span: float = maxf(1.0, data.seconds)
		draw_string(font, Vector2(PAD, 92), "movement", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, soft)
		var line := PackedVector2Array()
		for s in data.strip:
			var x: float = left + s[0] / span * wide
			draw_line(Vector2(x, 124), Vector2(x, 124 - minf(1.0, sqrt(s[2] * 2.0)) * 72), Color("3f6f8f"), 1.5)
			line.append(Vector2(x, 124 - s[1] * 72))
		if line.size() > 1:
			draw_polyline(line, Color("ffd98a", 0.8), 1.5)
		draw_string(font, Vector2(PAD, 112), "brightness", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("ffd98a"))
		var y := 146.0
		for r in ROWS:
			draw_string(font, Vector2(PAD, y + 5), r[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, r[1])
			draw_line(Vector2(left, y), Vector2(left + wide, y), Color(1, 1, 1, 0.07))
			var list: Array = data.presses if r[0] == "press" else data.events.filter(func(e): return e.k == r[0])
			for e in list:
				var x: float = left + e.t / span * wide
				draw_line(Vector2(x, y - 6), Vector2(x, y + 6), Color(r[1], 0.75), 1.5)
			y += 17
		var step := 5.0 if span <= 60 else (15.0 if span <= 200 else 30.0)
		var at := 0.0
		while at <= span:
			draw_string(font, Vector2(left + at / span * wide - 8, y + 10), "%d" % at, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, soft)
			at += step
		for i in pictures.size():
			var p := Vector2(PAD + (i % 4) * (cell.x + PAD), 314 + (i / 4) * (cell.y + 44))
			draw_texture_rect(pictures[i], Rect2(p, cell), false)
			draw_string(font, p + Vector2(0, cell.y + 20), "%.1f s  %s" % [data.picks[i].t, data.picks[i].why], HORIZONTAL_ALIGNMENT_LEFT, cell.x, 16, ink)
