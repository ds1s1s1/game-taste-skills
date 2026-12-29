extends SceneTree
# Plays a Godot project from outside: nothing is added to the project itself.
# Started by playtest.py as `godot --path <project> -s probe.gd -- <config.json>`.

const HP := ["hp", "health", "hit_points", "hitpoints", "life", "lives", "current_health", "current_hp", "cur_hp"]
const SAMPLE := Vector2i(96, 54)

var cfg: Dictionary
var out: String
var t := 0.0
var frame := 0
var ended := ""
var bot: Node
var events: Array = []        # {t, k, w}: what happened, seen from outside
var presses: Array = []       # {t, a}
var marks: Array = []         # notes, wins and failures reported by the bot
var shots: Array = []
var strip: Array = []         # one entry per sample: luma, motion, share of near-black
var texts := {}               # instance id -> record of one text on screen
var text_log: Array = []
var pending_shots: Array = []
var busy_shot := false

var _players := {}            # audio players -> last playback position
var _particles := {}
var _hp := {}                 # node -> {prop, value}
var _view: Array[Vector3] = []  # where the camera was in the last frames
var _last_jolt := -1.0
var _timers := {}
var _streams := {}           # sounds made in code have no file name; they are told apart by their data
var _spawned := 0
var _freed := 0
var _scene_id := 0
var _scale := 1.0
var _scale_used := 1.0        # the time scale this frame's delta was made with
var _paused := false
var _last_sample: PackedByteArray
var _next_sample := 0.0
var _next_text := 0.0
var _next_shot := 0.0
var _shot_every := 5.0
var _last_moment := -9.0
var _peak_nodes := 0
var _first_nodes := 0
var _started_ms := 0
var _cpu: Array = []          # ms the game's own scripts and physics took, frame by frame
var _work_us := 0
var _off := {}                # texts that never came on screen
var _blank := {}              # labels that show their plate but no words
var _saved := false
var _mouse_origin := Vector2i(0, 0)
var _mouse_want := Vector2(-1, -1)
var _mouse_bad := 0
var _mouse_frames := 0


func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	cfg = JSON.parse_string(FileAccess.get_file_as_string(args[0]))
	out = cfg.out
	seed(int(cfg.seed))
	node_added.connect(_on_added)
	node_removed.connect(_on_removed)
	for last in [false, true]:  # one runs before every node of the game, one after
		var w := Watcher.new()
		w.probe = self
		w.last = last
		w.name = "TastePlaytest%d" % int(last)
		w.process_mode = Node.PROCESS_MODE_ALWAYS
		w.process_priority = 100000 if last else -100000
		w.process_physics_priority = w.process_priority
		root.add_child(w)
	var path: String = cfg.scene if cfg.scene else ProjectSettings.get_setting("application/run/main_scene", "")
	if path == "" or change_scene_to_file(path) != OK:
		ended = "no main scene could be opened"
		finish()
		return
	_shot_every = maxf(0.5, float(cfg.seconds) / float(cfg.shots))
	bot = load(cfg.bot).new()
	bot.probe = self
	bot.process_mode = Node.PROCESS_MODE_ALWAYS
	bot.name = "TasteBot"
	root.add_child.call_deferred(bot)
	_started_ms = Time.get_ticks_msec()
	_run_bot.call_deferred()


func _run_bot() -> void:
	await process_frame
	await process_frame
	await bot.play()
	if ended == "":
		ended = "the bot gave up" if marks.any(func(m): return m.k == "fail") else "the bot finished"
		await create_timer(0.5, true, false, true).timeout
		finish()


func _finalize() -> void:
	if not _saved:
		ended = "the game quit by itself" if ended == "" else ended
		_save()


func tick(delta: float) -> void:
	if ended != "" and _saved:
		return
	# Engine.time_scale is part of the game's feel, so the clock here ignores it
	t += minf(delta / _scale_used, 0.1) if _scale_used > 0.0 else 1.0 / 60.0
	_scale_used = Engine.time_scale
	frame += 1
	_steer_mouse()
	_watch_engine()
	_watch_nodes()
	if t >= _next_sample:
		_next_sample = t + 1.0 / 15.0
		_sample()
	if t >= _next_text:
		_next_text = t + 0.2
		_read_texts()
	if t >= _next_shot:
		_next_shot = t + _shot_every
		want_shot("")
	if frame % 30 == 0:
		_peak_nodes = maxi(_peak_nodes, int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT)))
		if _first_nodes == 0 and t > 2.0:
			_first_nodes = _peak_nodes
	if t >= float(cfg.seconds) and ended == "":
		ended = "time limit"
		finish()


func close_frame() -> void:
	if frame % 4 == 0:
		_cpu.append(snappedf(_work_us / 1000.0, 0.01))
	_work_us = 0


func event(kind: String, what := "") -> void:
	events.append({"t": snappedf(t, 0.001), "k": kind, "w": what})


# ---- what the game does ----

func _on_added(n: Node) -> void:
	if n is AudioStreamPlayer or n is AudioStreamPlayer2D or n is AudioStreamPlayer3D:
		_players[n] = -1.0
	elif n is GPUParticles2D or n is GPUParticles3D or n is CPUParticles2D or n is CPUParticles3D:
		_particles[n] = false
	elif not (n is Control):
		_spawned += 1
	if n.get_script() != null and not (n is Window or n is CanvasLayer or String(n.name).to_lower() in ["hud", "ui"]):  # a display only repeats the number
		_find_hp.call_deferred(n)


func _on_removed(n: Node) -> void:
	if _hp.has(n):
		event("gone", _label(n))
		moment("gone " + _label(n))
	_players.erase(n)
	_particles.erase(n)
	_hp.erase(n)
	if not (n is Control):
		_freed += 1


func _find_hp(n) -> void:
	if not is_instance_valid(n) or n == bot:
		return
	for p in n.get_property_list():
		if p.usage & PROPERTY_USAGE_SCRIPT_VARIABLE and String(p.name).trim_prefix("_").to_lower() in HP and p.type in [TYPE_INT, TYPE_FLOAT, TYPE_NIL]:
			var v = n.get(p.name)
			if v is int or v is float:
				_hp[n] = {"prop": p.name, "value": float(v), "last": -9, "row": 0}
				return


func _watch_nodes() -> void:
	for p in _players:
		if not is_instance_valid(p):
			continue
		if p.playing:
			var at: float = p.get_playback_position()
			if _players[p] < 0.0 or at < _players[p] - 0.02:
				event("sound", _sound_name(p))
			_players[p] = at
		else:
			_players[p] = -1.0
	for p in _particles:
		if is_instance_valid(p):
			if p.emitting and not _particles[p]:
				event("particles", _label(p))
			_particles[p] = p.emitting
	for n in _hp:
		if not is_instance_valid(n):
			continue
		var now := float(n.get(_hp[n].prop))
		if now < _hp[n].value:
			_hp[n].row = _hp[n].row + 1 if _hp[n].last == frame - 1 else 1
			_hp[n].last = frame
			if _hp[n].row > 3 and "life" in String(_hp[n].prop):  # it runs down by itself: a lifetime, not health
				_timers[_label(n)] = true
		if _timers.has(_label(n)):
			pass
		elif now < _hp[n].value:
			event("damage", _label(n))
			moment("damage " + _label(n))
		elif now > _hp[n].value:
			event("heal", _label(n))
		_hp[n].value = now
	if _spawned > 0:
		event("spawn", str(_spawned))
	if _freed > 0:
		event("free", str(_freed))
	_spawned = 0
	_freed = 0


func _watch_engine() -> void:
	var s := current_scene
	if s != null and s.get_instance_id() != _scene_id:
		_scene_id = s.get_instance_id()
		event("scene", s.scene_file_path)
		moment("scene " + s.scene_file_path.get_file())
	if not is_equal_approx(Engine.time_scale, _scale):
		if Engine.time_scale < _scale:
			event("slow", "%.2f" % Engine.time_scale)
		_scale = Engine.time_scale
	if paused != _paused:
		_paused = paused
		event("pause" if paused else "unpause")
	var c3 := root.get_camera_3d()
	if c3:
		_watch_view(c3.get_camera_transform().origin * 100.0 + c3.get_camera_transform().basis.get_euler() * 300.0, 1.5)
	else:
		var c := root.canvas_transform
		_watch_view(Vector3(c.origin.x, c.origin.y, c.get_rotation() * 300.0) * _to_pixels().x, 1.5)


# a jolt is a change of speed; a camera that follows smoothly has none
func _watch_view(now: Vector3, least: float) -> void:
	_view.append(now)
	if _view.size() < 3:
		return
	if (_view[2] - 2.0 * _view[1] + _view[0]).length() > least and t > _last_jolt + 0.05:
		_last_jolt = t
		event("camera")
	_view.pop_front()


func _sound_name(p: Node) -> String:
	if p.stream == null or p.stream.resource_path:
		return p.stream.resource_path.get_file().get_basename() if p.stream else _label(p)
	var id: int = p.stream.get_instance_id()
	if not _streams.has(id):
		_streams[id] = "%s sound %d" % [_label(p), _streams.size() + 1]
	return _streams[id]


func _label(n: Node) -> String:
	var script_name := ""
	if n.get_script():
		script_name = String(n.get_script().get_global_name())
		if script_name == "":
			script_name = String(n.get_script().resource_path).get_file().get_basename()
	return script_name if script_name != "" else String(n.name).rstrip("0123456789@")


# ---- what the player sees ----

func _picture() -> Image:
	return root.get_texture().get_image()


func _sample() -> void:
	var img := _picture()
	if img == null or img.is_empty():
		return
	img.resize(SAMPLE.x, SAMPLE.y, Image.INTERPOLATE_BILINEAR)
	img.convert(Image.FORMAT_L8)
	var data := img.get_data()
	var sum := 0
	var dark := 0
	var moved := 0
	var had := _last_sample.size() == data.size()
	for i in data.size():
		var v := data[i]
		sum += v
		if v < 10:
			dark += 1
		if had and absi(v - _last_sample[i]) > 12:
			moved += 1
	_last_sample = data
	var n := float(data.size())
	strip.append([snappedf(t, 0.01), snappedf(sum / n / 255.0, 0.001), snappedf(moved / n, 0.0001), snappedf(dark / n, 0.001)])


# keeps a picture of a moment, but never more than one each second
func moment(what: String) -> void:
	if t - _last_moment > 1.0 and shots.size() < int(cfg.shots) * 3:
		_last_moment = t
		pending_shots.append({"at": t + 0.05, "why": what})


func want_shot(why: String) -> void:
	pending_shots.append({"at": t, "why": why})


func take_due_shots() -> void:
	while not pending_shots.is_empty() and pending_shots[0].at <= t:
		var s: Dictionary = pending_shots.pop_front()
		var img := _picture()
		if img == null or img.is_empty():
			return
		var file := "%03d_%06.1f.jpg" % [shots.size(), t]
		var look := _look(img)
		if shots.size() < 24:
			_measure_people(look)
		shots.append({"file": file, "t": snappedf(t, 0.01), "why": s.why, "look": look})
		img.save_jpg(out.path_join("shots").path_join(file), 0.9)


func _look(img: Image) -> Dictionary:
	var small := img.duplicate() as Image
	small.resize(160, 90, Image.INTERPOLATE_BILINEAR)
	var hues := {}
	var flat := {}
	var dark := 0
	var lum: Array = []
	var sat := 0.0
	for y in 90:
		for x in 160:
			var c := small.get_pixel(x, y)
			var l := c.get_luminance()
			lum.append(l)
			if l < 0.03:
				dark += 1
			sat += c.s
			var key := (int(c.r * 15) << 8) | (int(c.g * 15) << 4) | int(c.b * 15)
			flat[key] = flat.get(key, 0) + 1
			if c.s > 0.25 and c.v > 0.15:
				var h := int(c.h * 12) % 12
				hues[h] = hues.get(h, 0) + 1
	lum.sort()
	var n := lum.size()
	var big := 0
	for k in flat:
		big = maxi(big, flat[k])
	var families := 0
	for h in hues:
		if hues[h] > n * 0.02:
			families += 1
	var look := {"dark": snappedf(float(dark) / n, 0.01), "p5": snappedf(lum[int(n * 0.05)], 0.01), "p95": snappedf(lum[int(n * 0.95)], 0.01),
		"mean": snappedf(sat / n, 0.01), "flat": snappedf(float(big) / n, 0.01), "engine_gray": snappedf(float(flat.get(0x444, 0)) / n, 0.01), "colors": flat.size(), "hues": families}
	look["paused"] = paused
	small.resize(8, 5, Image.INTERPOLATE_BILINEAR)
	look["grid"] = []
	for y in 5:
		for x in 8:
			var c := small.get_pixel(x, y)
			look.grid.append_array([c.r8, c.g8, c.b8])
	return look


func _find_hero() -> Node:
	var n: Node = get_first_node_in_group("player")
	if n:
		return n
	for name_ in ["player*", "hero*"]:
		for c in root.find_children("*", "", true, false):
			var file: String = c.get_script().resource_path.get_file().to_lower() if c.get_script() else ""
			if (String(c.name).to_lower().match(name_) or file.match(name_)) and (c is Node2D or c is Node3D):
				return c
	return null


func _nearest_foe(hero: Node) -> Node:
	var best: Node2D = null
	for n in _hp:
		var body = n if not is_instance_valid(n) or n is Node2D else n.get_parent()  # health is often a node of its own
		if not is_instance_valid(body) or not (body is Node2D and hero is Node2D) or float(n.get(_hp[n].prop)) <= 0.0:
			continue
		if body == hero or hero.is_ancestor_of(body) or body.is_ancestor_of(hero) or not body.is_visible_in_tree():
			continue
		if not root.get_visible_rect().has_point(body.get_global_transform_with_canvas().origin):
			continue
		if best == null or hero.global_position.distance_to(body.global_position) < hero.global_position.distance_to(best.global_position):
			best = body
	return best


func _measure_people(look: Dictionary) -> void:
	if get_first_node_in_group("stage_rooms") and not paused:
		var view := root.get_visible_rect().grow(20.0)
		look.things = get_nodes_in_group("stage_things").filter(func(t): return t.is_visible_in_tree() and view.has_point(t.get_global_transform_with_canvas().origin)).size()
	var hero := _find_hero()
	if hero == null or paused:
		return
	for who in [["hero", hero], ["foe", _nearest_foe(hero)]]:
		if who[1] and who[1].is_visible_in_tree():
			_measure(look, who[0], who[1])


# takes somebody out of the picture for one drawing, without the game noticing: what changed is them, and how well they can be seen
func _measure(look: Dictionary, who: String, n: Node) -> void:
	var parts: Array[RID] = []
	if n is Node2D:
		parts.append(n.get_canvas_item())
	else:
		var cam := root.get_camera_3d()
		if cam == null or n.is_ancestor_of(cam) and cam.global_position.distance_to(n.global_position) < 2.2:
			return  # first person: there is no hero to see
		for v in n.find_children("*", "VisualInstance3D", true, false):
			parts.append(v.get_instance())
	_show(parts, n is Node2D, false)
	var without := _picture()
	_show(parts, n is Node2D, true)
	var with := _picture()
	for i in [without, with]:
		i.resize(480, 270, Image.INTERPOLATE_BILINEAR)
		i.convert(Image.FORMAT_RGB8)
	var a := without.get_data()
	var b := with.get_data()
	var rows: Array = []
	var corners := PackedVector2Array()
	var far: Array = []
	for i in range(0, a.size(), 3):
		var d := Vector3(a[i] - b[i], a[i + 1] - b[i + 1], a[i + 2] - b[i + 2]).length() / 441.7
		if d > 0.05:
			rows.append(i / 1440)
			var at := Vector2(i / 3 % 480, i / 1440)
			corners.append_array([at, at + Vector2.RIGHT, at + Vector2.DOWN, at + Vector2.ONE])
			far.append(d)
	if rows.size() < 6:
		look[who] = 0.0
		return
	far.sort()
	look[who] = snappedf(far[int(far.size() * 0.8)], 0.001)
	look[who + "_size"] = snappedf((rows[int(rows.size() * 0.99)] - rows[int(rows.size() * 0.01)] + 1) / 270.0, 0.001)
	# a circle, a box or a diamond fills the string you would tie around it; a body with a head, arms and feet does not
	var string := Geometry2D.convex_hull(corners)
	var inside := 0.0
	for i in string.size() - 1:
		inside += string[i].cross(string[i + 1]) / 2.0
	look[who + "_plain"] = snappedf(rows.size() / maxf(1.0, absf(inside)), 0.01)
	var box := Rect2(corners[0], Vector2.ZERO)
	for c in corners:
		box = box.expand(c)
	look[who + "_box"] = snappedf(rows.size() / box.get_area(), 0.01)
	look[who + "_wide"] = snappedf(box.size.x / box.size.y, 0.01)


func _show(parts: Array[RID], flat: bool, on: bool) -> void:
	for p in parts:
		if flat:
			RenderingServer.canvas_item_set_visible(p, on)
		else:
			RenderingServer.instance_set_visible(p, on)
	RenderingServer.force_draw(false, 0.0)


func _to_pixels() -> Vector2:
	return Vector2(root.get_texture().get_size()) / root.get_visible_rect().size


func _read_texts() -> void:
	var seen := {}
	var img: Image = null
	var scale := _to_pixels()
	var screen := root.get_visible_rect()
	for c in _text_nodes(root):
		var s := _text_of(c)
		var rect: Rect2 = c.get_global_transform_with_canvas() * Rect2(Vector2.ZERO, c.size)
		if s.strip_edges() == "":
			var plate = c.get_theme_stylebox("normal")
			if not c is Button and plate is StyleBoxFlat and plate.bg_color.a > 0.2 and screen.intersection(rect).get_area() > screen.get_area() * 0.01:
				var where := "%s (%d x %d at %d, %d)" % [c.name, rect.size.x, rect.size.y, rect.position.x, rect.position.y]
				_blank[where] = _blank.get(where, 0) + 1
			continue
		var id: int = c.get_instance_id()
		if not screen.intersects(rect):
			_off[s.left(80)] = true
			continue
		_off.erase(s.left(80))
		seen[id] = true
		var rec: Dictionary = texts.get(id, {})
		if rec.is_empty() or rec.text != s:
			if not rec.is_empty():
				_close_text(rec)
			rec = {"text": s, "node": String(c.name), "type": c.get_class(), "from": snappedf(t, 0.01), "to": t, "px": 0.0,
				"full": -1.0, "contrast": -1.0, "looked": 0, "next": 0.0, "cut": _is_cut(c, rect, screen), "plain": _is_engine_font(c), "digits": s.strip_edges().is_valid_float()}
			texts[id] = rec
			if s.length() > 12:
				event("text", s.left(60))
		rec.to = t
		var px: float = _font_px(c) * c.get_global_transform_with_canvas().get_scale().y * scale.y
		rec.px = maxf(rec.px, snappedf(px * 1080.0 / root.get_texture().get_height(), 0.1))  # some texts grow when they appear
		if rec.full < 0.0 and _all_shown(c):
			rec.full = t
		if rec.full >= 0.0 and rec.looked < 5 and t >= rec.next:  # a few times, further and further apart: the text fades in, or the whole screen does
			rec.next = t + 0.15 * pow(2.0, rec.looked)
			rec.looked += 1
			if img == null:
				img = _picture()
			var ink: Rect2 = c.get_global_transform_with_canvas() * _ink(c)
			rec.contrast = maxf(rec.contrast, _contrast(img, Rect2(ink.position * scale, ink.size * scale)))
	for id in texts.keys():
		if not seen.has(id):
			_close_text(texts[id])
			texts.erase(id)


func _close_text(rec: Dictionary) -> void:
	rec.to = snappedf(rec.to, 0.01)
	rec.full = snappedf(rec.full, 0.01)
	if text_log.size() < 1500:
		text_log.append(rec)


func _text_nodes(n: Node, found: Array = []) -> Array:
	if (n is Label or n is RichTextLabel or n is Button) and n.is_visible_in_tree() and _alpha(n) > 0.3:
		found.append(n)
	if n is CanvasItem and not n.visible:
		return found
	for c in n.get_children():
		_text_nodes(c, found)
	return found


func _alpha(n: CanvasItem) -> float:
	var a := n.self_modulate.a
	var p: Node = n
	while p is CanvasItem:
		a *= p.modulate.a
		p = p.get_parent()
	return a


func _text_of(c: Control) -> String:
	return c.get_parsed_text() if c is RichTextLabel else c.text


func _all_shown(c: Control) -> bool:
	return c is Button or c.visible_ratio >= 0.999


func _font_px(c: Control) -> float:
	if c is Label and c.label_settings:
		return c.label_settings.font_size
	return c.get_theme_font_size("normal_font_size" if c is RichTextLabel else "font_size")


func _is_engine_font(c: Control) -> bool:
	if c is Label and c.label_settings and c.label_settings.font:
		return false
	return c.get_theme_font("normal_font" if c is RichTextLabel else "font") == ThemeDB.fallback_font


func _is_cut(c: Control, rect: Rect2, screen: Rect2) -> bool:
	if (rect.position.x < -4.0 or rect.end.x > screen.end.x + 4.0) and c.size.x <= c.get_combined_minimum_size().x + 1.0:
		return true
	return c is Label and c.get_visible_line_count() < c.get_line_count()


# where the letters are: a label is often as wide as the screen, and two words in it are less than nothing
func _ink(c: Control) -> Rect2:
	var all := Rect2(Vector2.ZERO, c.size)
	if not c is Label or not c.has_method("get_character_bounds"):
		return all
	var ink := Rect2()
	for i in mini(c.text.length(), 200):
		var one: Rect2 = c.get_character_bounds(i)
		if one.has_area():
			ink = ink.merge(one) if ink.has_area() else one
	return ink if ink.has_area() else all


func _contrast(img: Image, r: Rect2) -> float:
	var clip := Rect2i(r).intersection(Rect2i(Vector2i.ZERO, img.get_size()))
	if clip.size.x < 4 or clip.size.y < 4:
		return -1.0
	var lum: Array = []
	var step := maxi(1, int(sqrt(clip.size.x * clip.size.y / 6000.0)))
	for y in range(clip.position.y, clip.end.y, step):
		for x in range(clip.position.x, clip.end.x, step):
			var c := img.get_pixel(x, y).srgb_to_linear()
			lum.append(0.2126 * c.r + 0.7152 * c.g + 0.0722 * c.b)
	lum.sort()
	# the ground is what most of the box shows; the letters are the few pixels farthest from it
	var ground: float = lum[lum.size() / 2] + 0.05
	return snappedf(maxf((lum[int(lum.size() * 0.996)] + 0.05) / ground, ground / (lum[int(lum.size() * 0.004)] + 0.05)), 0.1)


# ---- input ----

func press(action: String, down: bool) -> void:
	if down:
		presses.append({"t": snappedf(t, 0.001), "a": action})
	var sent := false
	for e in InputMap.action_get_events(action):
		if e is InputEventKey or e is InputEventMouseButton or e is InputEventJoypadButton:
			var ev := e.duplicate()
			ev.pressed = down
			if ev.device == -1:  # an action that takes any device; since 4.7 keyboard and mouse have numbers of their own
				ev.device = _device(ev)
			if ev is InputEventKey and ev.keycode == 0:
				ev.keycode = ev.physical_keycode
			if ev is InputEventMouseButton:
				ev.position = _mouse_want
				ev.global_position = _mouse_want
			Input.parse_input_event(ev)
			sent = true
			break
	if not sent:
		var a := InputEventAction.new()
		a.action = action
		a.pressed = down
		Input.parse_input_event(a)
	Input.flush_buffered_events()


# Since 4.8 the keyboard and the mouse have device numbers of their own; before that both were 0.
func _device(ev: InputEvent) -> int:
	var id := "DEVICE_ID_MOUSE" if ev is InputEventMouse else "DEVICE_ID_KEYBOARD"
	if ev is InputEventJoypadButton or not ClassDB.class_has_integer_constant("InputEvent", id):
		return 0
	return ClassDB.class_get_integer_constant("InputEvent", id)


func point(at: Vector2) -> void:
	var ev := InputEventMouseMotion.new()
	if _mouse_want.x >= 0.0:
		ev.relative = (at - _mouse_want) * _to_window()
	_mouse_want = at
	ev.device = _device(ev)
	ev.position = at * _to_window()
	ev.global_position = ev.position
	Input.parse_input_event(ev)


# turns the head in a game that has captured the mouse
func look(by: Vector2) -> void:
	var ev := InputEventMouseMotion.new()
	ev.device = _device(ev)
	ev.relative = by
	ev.screen_relative = by
	ev.position = root.get_mouse_position()
	Input.parse_input_event(ev)


func click(at: Vector2, down: bool) -> void:
	if down:
		presses.append({"t": snappedf(t, 0.001), "a": "click"})
	var ev := InputEventMouseButton.new()
	ev.device = _device(ev)
	ev.button_index = MOUSE_BUTTON_LEFT
	ev.button_mask = MOUSE_BUTTON_MASK_LEFT if down else 0
	ev.position = at * _to_window()
	ev.global_position = ev.position
	ev.pressed = down
	Input.parse_input_event(ev)
	Input.flush_buffered_events()


func _to_window() -> Vector2:
	return root.get_screen_transform().get_scale()


# On an invisible desktop the pointer cannot move, so the window moves under it instead.
func _steer_mouse() -> void:
	if _mouse_want.x < 0.0 or Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		return
	_mouse_frames += 1
	var got := root.get_mouse_position()
	if got.distance_to(_mouse_want) < 2.0:
		return
	_mouse_bad += 1
	if not cfg.hidden:
		Input.warp_mouse(_mouse_want)
		return
	var origin := Vector2i(got * _to_window()) + root.position
	if absi(origin.x) < 20000 and absi(origin.y) < 20000:
		root.position = origin - Vector2i(_mouse_want * _to_window())


# ---- the end ----

func finish() -> void:
	take_due_shots()
	want_shot("last frame")
	pending_shots.back().at = 0.0
	take_due_shots()
	_save()
	quit()


func _save() -> void:
	_saved = true
	for id in texts:
		_close_text(texts[id])
	var actions := {}
	for a in InputMap.get_actions():
		if not String(a).begins_with("ui_"):
			actions[a] = InputMap.action_get_events(a).map(func(e): return e.as_text())
	events = events.filter(func(e): return not (e.k in ["damage", "heal"] and _timers.has(e.w)))
	var f := FileAccess.open(out.path_join("data.json"), FileAccess.WRITE)
	f.store_string(JSON.stringify({"ended": ended, "seconds": snappedf(t, 0.01), "real_seconds": (Time.get_ticks_msec() - _started_ms) / 1000.0,
		"frames": frame, "events": events, "presses": presses, "marks": marks, "shots": shots, "strip": strip, "texts": text_log, "actions": actions,
		"cpu_ms": _cpu, "nodes_start": _first_nodes, "nodes_peak": _peak_nodes, "nodes_end": int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT)),
		"orphans": int(Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT)), "off_screen": _off.keys(), "blank": _blank, "mouse_off": float(_mouse_bad) / maxi(1, _mouse_frames),
		"has_hp": not _hp.is_empty() or events.any(func(e): return e.k == "damage"),
		"size": [root.get_texture().get_width(), root.get_texture().get_height()], "name": ProjectSettings.get_setting("application/config/name", "")}))


class Watcher extends Node:
	static var from := 0
	var probe
	var last: bool

	func _ready() -> void:
		if last:
			RenderingServer.frame_post_draw.connect(probe.take_due_shots)

	func _physics_process(_delta: float) -> void:
		_clock()

	func _process(delta: float) -> void:
		_clock()
		if last:
			probe.close_frame()
			probe.tick(delta)

	func _clock() -> void:
		if last:
			probe._work_us += Time.get_ticks_usec() - from
		else:
			from = Time.get_ticks_usec()
