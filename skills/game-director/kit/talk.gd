extends CanvasLayer
## Dialogue that is timed like speech. Add as an autoload named "Talk".
##   await Talk.say("res://talk/mira.txt")      plays a file, returns the last label it reached
##   await Talk.lines("MIRA: You left the light on.\n(wait 0.6)\nYOU: I was up.")
## The text format, one thing per line:
##   MIRA: Words she says.          a line. End it with -- and the next speaker cuts in.
##   A line without a name          a note or an action, shown without a voice
##   (wait 0.8)                     silence
##   (do lamp_off)                  sends the signal `asked("lamp_off")` to your game
##   (if met_mira) MIRA: Again?     only when Talk.facts["met_mira"] is true;  (if not ...) works too
##   (set met_mira)                 remembers it
##   - What you may answer -> door  a choice; lines that follow each other form one question
##   = door                         a label
##   -> door                        go there;  -> end stops
## Give each speaker a body, a pitch and a color once:
##   Talk.cast["MIRA"] = {"node": mira, "pitch": 1.3, "color": Color("e9c46a"), "pace": 0.9}

signal asked(what: String)
signal line_shown(who: String, text: String)

var cast := {}
var facts := {}
var pace := 1.0            ## the player's text speed; Settings writes to it
var advance := "ui_accept" ## the action that goes on
var busy := false

var _box: PanelContainer
var _name: Label
var _text: Label
var _choices: VBoxContainer
var _skip := false
var _picked := -1


func _ready() -> void:
	layer = 80
	process_mode = PROCESS_MODE_ALWAYS
	_box = PanelContainer.new()
	var skin := StyleBoxFlat.new()
	skin.bg_color = Color(0.07, 0.07, 0.09, 0.92)
	skin.set_corner_radius_all(6)
	skin.content_margin_left = 22
	skin.content_margin_right = 22
	skin.content_margin_top = 14
	skin.content_margin_bottom = 16
	_box.add_theme_stylebox_override("panel", skin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 6)
	_name = Label.new()
	_text = Label.new()
	_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_choices = VBoxContainer.new()
	for c in [_name, _text, _choices]:
		column.add_child(c)
	_box.add_child(column)
	add_child(_box)
	_box.hide()


func say(file: String) -> String:
	if not FileAccess.file_exists(file):
		push_error("Talk: %s is missing. For an exported game, add *.txt to the filter of non-resource files in the export preset" % file)
	return await lines(FileAccess.get_file_as_string(file))


func lines(script: String) -> String:
	if busy:
		return ""
	busy = true
	var all := Array(script.split("\n")).map(func(s): return s.strip_edges()).filter(func(s): return s != "" and not s.begins_with("#"))
	var at := 0
	var label := ""
	while at < all.size():
		var s: String = all[at]
		at += 1
		if s.begins_with("(if "):
			var test := s.substr(4, s.find(")") - 4)
			var want := not test.begins_with("not ")
			if bool(facts.get(test.trim_prefix("not "), false)) != want:
				continue
			s = s.substr(s.find(")") + 1).strip_edges()
		if s.begins_with("= "):
			label = s.substr(2)
		elif s.begins_with("->"):
			var goal := s.substr(2).strip_edges()
			if goal == "end":
				break
			at = all.find("= " + goal)
			if at < 0:
				push_error("Talk: no label '%s'" % goal)
				break
		elif s.begins_with("- "):
			var options: Array = [s]
			while at < all.size() and all[at].begins_with("- "):
				options.append(all[at])
				at += 1
			var goal: String = await _ask(options)
			if goal != "":
				at = all.find("= " + goal)
				if at < 0:
					push_error("Talk: no label '%s'" % goal)
					break
		elif s.begins_with("(wait "):
			_box.hide()
			await _pause(float(s.trim_prefix("(wait ")))
		elif s.begins_with("(do "):
			asked.emit(s.substr(4).trim_suffix(")"))
		elif s.begins_with("(set "):
			facts[s.substr(5).trim_suffix(")")] = true
		else:
			var cut := s.find(": ")
			var who := s.left(cut) if cut > 0 and s.left(cut) == s.left(cut).to_upper() else ""
			await _line(who, s.substr(cut + 2) if who != "" else s)
	_box.hide()
	busy = false
	return label


func _line(who: String, words: String) -> void:
	var c: Dictionary = cast.get(who, {})
	var interrupted := words.ends_with("--")
	words = words.trim_suffix("--") + ("\u2014" if interrupted else "")
	_name.text = String(c.get("name", who.capitalize()))
	_name.visible = who != ""
	_name.add_theme_color_override("font_color", c.get("color", Color(0.75, 0.72, 0.65)))
	_text.text = words
	_text.visible_characters = 0
	_place(c.get("node"))
	_box.show()
	line_shown.emit(who, words)
	_skip = false
	var speed: float = 0.032 / maxf(0.1, pace * float(c.get("pace", 1.0)))
	for i in words.length():
		_text.visible_characters = i + 1
		_place(c.get("node"))
		var ch := words[i]
		if who != "" and i % 3 == 0 and ch != " " and _sound():
			_sound().play("voice", c.get("node"), -4.0, float(c.get("pitch", 1.0)), "Voice")
		if _skip:
			break
		var beat := speed
		if i < words.length() - 1:  # people breathe at commas and stop at full stops
			if ch in ".?!\u061f\u2026":
				beat = speed * 11.0
			elif ch in ",;:\u060c\u2014":
				beat = speed * 6.0
		await _pause(beat, true)
	_text.visible_characters = -1
	if interrupted:
		return
	_skip = false
	while not _skip:
		_place(c.get("node"))
		await get_tree().process_frame


func _ask(options: Array) -> String:
	_name.hide()
	_text.hide()
	_picked = -1
	for i in options.size():
		var b := Button.new()
		b.text = options[i].substr(2).get_slice("->", 0).strip_edges()
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.pressed.connect(func(): _picked = i)
		b.focus_entered.connect(func(): if _sound(): _sound().play("ui_move"))
		_choices.add_child(b)
	_place(null)
	_box.show()
	await get_tree().process_frame
	_choices.get_child(0).grab_focus()
	while _picked < 0:
		await get_tree().process_frame
	if _sound():
		_sound().play("ui_ok")
	for b in _choices.get_children():
		b.queue_free()
	_text.show()
	_box.hide()
	return options[_picked].get_slice("->", 1).strip_edges() if "->" in options[_picked] else ""


func _sound() -> Node:
	var s := get_node_or_null("/root/Sound")
	return s if s and s.has_method("hush") else null


# over the speaker's head when they have a body on screen, at the bottom when they do not
func _place(node) -> void:
	if not is_instance_valid(node):  # they may have left with their scene
		node = null
	var screen := get_viewport().get_visible_rect().size
	var wide := minf(screen.x * 0.62, 760.0) if node == null else minf(screen.x * 0.36, 420.0)
	_text.custom_minimum_size.x = minf(wide, _text.get_theme_font("font").get_string_size(_text.text, HORIZONTAL_ALIGNMENT_LEFT, -1, _text.get_theme_font_size("font_size")).x + 4.0)
	_box.reset_size()
	var at := Vector2(screen.x / 2.0, screen.y - 40.0)
	if node is Node2D:
		at = node.get_global_transform_with_canvas().origin + Vector2(0, float(node.get_meta("talk_height", -70.0)))
	elif node is Node3D and get_viewport().get_camera_3d():
		at = get_viewport().get_camera_3d().unproject_position(node.global_position + Vector3.UP * float(node.get_meta("talk_height", 2.0)))
	_box.position = (at - Vector2(_box.size.x / 2.0, _box.size.y)).clamp(Vector2(16, 16), (screen - _box.size - Vector2(16, 16)).max(Vector2(16, 16)))


func _pause(seconds: float, may_skip := false) -> void:
	while seconds > 0.0 and not (may_skip and _skip):
		await get_tree().process_frame
		seconds -= minf(get_process_delta_time() / maxf(Engine.time_scale, 0.001), 0.05)


func _unhandled_input(event: InputEvent) -> void:
	if busy and _box.visible and _choices.get_child_count() == 0 and (event.is_action_pressed(advance) or (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT)):
		_skip = true
		if _sound():
			_sound().play("ui_move", null, -8.0)
		get_viewport().set_input_as_handled()
