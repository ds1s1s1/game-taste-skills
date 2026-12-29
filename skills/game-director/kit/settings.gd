extends CanvasLayer
## Pause and options, for keyboard, mouse and gamepad. Add as an autoload named "Settings".
## Opens with the action "pause" (or Escape / Start when there is no such action). Saves by itself.
## Settings.can_pause = false during a title screen or a scene that must not stop.
## Changes nothing in the game until the player moves something here; only that is saved.

const FILE := "user://kit_settings.cfg"
var values := {"sound": 1.0, "music": 1.0, "shake": 1.0, "flashes": 1.0, "text speed": 1.0, "text size": 1.0, "fullscreen": false}

var can_pause := true
var words := {"title": "Paused", "resume": "Resume", "quit": "Quit game", "sound": "Sound", "music": "Music", "shake": "Screen shake", "flashes": "Flashes", "text speed": "Text speed", "text size": "Text size", "fullscreen": "Full screen"}

var _panel: Control
var _first: Button
var _was_paused := false
var _was_focused: Control
var _was_mouse := Input.MOUSE_MODE_VISIBLE
var _chosen := {}  # what the player has changed, now or on another day
var _base_size := 0


func _ready() -> void:
	layer = 100
	process_mode = PROCESS_MODE_ALWAYS
	_load.call_deferred()  # after the autoloads that make the buses


func _load() -> void:
	values.sound = minf(db_to_linear(AudioServer.get_bus_volume_db(0)), 1.0)
	if AudioServer.get_bus_index("Music") >= 0:
		values.music = minf(db_to_linear(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Music"))), 1.0)
	values.fullscreen = _is_full()
	var f := ConfigFile.new()
	if f.load(FILE) == OK:
		for k in f.get_section_keys("settings"):
			if values.has(k):
				values[k] = f.get_value("settings", k)
				_chosen[k] = values[k]
				_apply(k)


func open() -> void:
	if _panel:
		return
	_was_paused = get_tree().paused
	_was_focused = get_viewport().gui_get_focus_owner()
	_was_mouse = Input.mouse_mode
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true
	_build()
	_first.grab_focus()


func close() -> void:
	if _panel == null:
		return
	_panel.queue_free()
	_panel = null
	get_tree().paused = _was_paused
	Input.mouse_mode = _was_mouse
	if is_instance_valid(_was_focused) and _was_focused.is_visible_in_tree():
		_was_focused.grab_focus()
	var f := ConfigFile.new()
	for k in _chosen:
		f.set_value("settings", k, _chosen[k])
	f.save(FILE)


func _input(event: InputEvent) -> void:
	var asked: bool = event.is_action_pressed("pause") if InputMap.has_action("pause") else (event.is_action_pressed("ui_cancel") or (event is InputEventJoypadButton and event.pressed and event.button_index == JOY_BUTTON_START))
	if _panel and (asked or event.is_action_pressed("ui_cancel")):
		close()
	elif asked and can_pause:
		open()
	else:
		return
	get_viewport().set_input_as_handled()


func _build() -> void:
	_panel = ColorRect.new()
	_panel.color = Color(0.03, 0.03, 0.05, 0.78)
	_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_panel)
	var middle := CenterContainer.new()
	middle.set_anchors_preset(Control.PRESET_FULL_RECT)
	_panel.add_child(middle)
	var list := VBoxContainer.new()
	list.custom_minimum_size.x = 460
	list.add_theme_constant_override("separation", 12)
	middle.add_child(list)
	var title := Label.new()
	title.text = words.title
	title.add_theme_font_size_override("font_size", 40)
	list.add_child(title)
	_first = _button(list, words.resume, close)
	for k in values:
		var row := HBoxContainer.new()
		var l := Label.new()
		l.text = words[k]
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(l)
		var c: Control
		if values[k] is bool:
			c = CheckButton.new()
			c.button_pressed = values[k]
			c.toggled.connect(_set_value.bind(k))
		else:
			c = HSlider.new()
			c.min_value = 0.5 if k.begins_with("text") else 0.0
			c.max_value = 2.0 if k == "text speed" else (1.6 if k == "text size" else 1.0)
			c.step = 0.1
			c.value = values[k]
			c.custom_minimum_size = Vector2(200, 28)
			c.value_changed.connect(_set_value.bind(k))
		row.add_child(c)
		list.add_child(row)
	_button(list, words.quit, get_tree().quit)


func _button(list: Node, text: String, then: Callable) -> Button:
	var b := Button.new()
	b.text = text
	b.pressed.connect(then)
	list.add_child(b)
	return b


func _set_value(value, key: String) -> void:
	values[key] = value
	_chosen[key] = value
	_apply(key)
	var s := get_node_or_null("/root/Sound")
	if s and s.has_method("hush"):
		s.play("ui_move")


func _apply(key: String) -> void:
	var feel := get_node_or_null("/root/Feel")
	var talk := get_node_or_null("/root/Talk")
	match key:
		"sound":
			AudioServer.set_bus_volume_db(0, linear_to_db(maxf(values.sound, 0.0001)))
		"music":
			var music := AudioServer.get_bus_index("Music")
			if music >= 0:
				AudioServer.set_bus_volume_db(music, linear_to_db(maxf(values.music, 0.0001)))
		"shake":
			if feel and "shake_scale" in feel:
				feel.shake_scale = values.shake
		"flashes":
			if feel and "flash_scale" in feel:
				feel.flash_scale = values.flashes
		"text speed":
			if talk and "pace" in talk:
				talk.pace = values["text speed"]
		"text size":
			var theme := ThemeDB.get_project_theme()
			if theme == null:
				theme = ThemeDB.get_default_theme()
			if _base_size == 0:
				_base_size = theme.default_font_size if theme.default_font_size > 0 else 24
			theme.default_font_size = int(_base_size * values["text size"])
		"fullscreen":
			if DisplayServer.get_name() != "headless" and values.fullscreen != _is_full():
				get_window().mode = Window.MODE_FULLSCREEN if values.fullscreen else Window.MODE_WINDOWED


func _is_full() -> bool:
	return get_window().mode in [Window.MODE_FULLSCREEN, Window.MODE_EXCLUSIVE_FULLSCREEN]
