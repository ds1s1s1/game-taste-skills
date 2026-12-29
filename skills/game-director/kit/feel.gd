extends Node
## Answers to what the player does. Add as an autoload named "Feel".
##   Feel.hit(enemy, 0.6, direction)     a hit: frozen moment, shake, flash, squash, sparks, sound
##   Feel.refuse(button_or_player)       "no, not now", in a way the player can feel
## Power goes from 0.1 (a tap) to 1.0 (the worst thing in the game). Keep 1.0 rare.
## The player can turn shake, flashes and frozen moments down; Settings writes to these.

var shake_scale := 1.0
var flash_scale := 1.0
var freeze_scale := 1.0

var _trauma := 0.0
var _push := Vector2.ZERO
var _time := 0.0
var _noise := FastNoiseLite.new()
var _frozen := 0.0
var _scale_used := 1.0  # the time scale this frame's delta was made with
var _speed_before := 1.0
var _flash := ShaderMaterial.new()
var _busy := {}
var _last_offset := Vector2.ZERO
var _last_roll := 0.0
var _camera: Node


func _ready() -> void:
	process_mode = PROCESS_MODE_ALWAYS
	process_priority = 1000
	_noise.frequency = 0.9
	var s := Shader.new()
	s.code = "shader_type canvas_item; uniform vec4 tint : source_color = vec4(1.0); uniform float amount = 1.0; void fragment() { COLOR = vec4(mix(COLOR.rgb, tint.rgb, amount * tint.a), COLOR.a); }"
	_flash.shader = s


## Everything at once, in the right proportions. `dir` is where the blow goes.
func hit(target: Node, power := 0.5, dir := Vector2.ZERO, sound := "hit") -> void:
	freeze(lerpf(0.03, 0.14, power))
	shake(lerpf(0.15, 0.7, power), dir * power * 14.0)
	if target is CanvasItem:
		flash(target)
		squash(target, 0.12 + power * 0.3)
	if target is Node2D:
		burst(target.global_position, dir, power)
	if _sound():
		_sound().play(sound if power < 0.75 else sound + "_heavy", target)
	rumble(power)


## Stops the world for a moment. 0.04 is a jab, 0.12 is a finishing blow.
func freeze(seconds: float) -> void:
	seconds *= freeze_scale
	if seconds < 0.012:
		return
	if _frozen <= 0.0:
		_speed_before = Engine.time_scale
	_frozen = maxf(_frozen, seconds)
	Engine.time_scale = 0.02


## Adds shake (0 to 1). `push` throws the camera one way first, which reads as force.
func shake(amount: float, push := Vector2.ZERO) -> void:
	_trauma = minf(1.0, _trauma + amount)
	_push += push


func flash(item: CanvasItem, color := Color.WHITE, seconds := 0.07) -> void:
	if flash_scale < 0.05 or _busy.has(item):
		return
	var before := item.material
	var m := _flash.duplicate() as ShaderMaterial
	m.set_shader_parameter("tint", Color(color, flash_scale))
	item.material = m
	# children such as sprites under a body take the material of their parent
	var kids := item.get_children().filter(func(c): return c is CanvasItem and not c.use_parent_material)
	for c in kids:
		c.use_parent_material = true
	_busy[item] = true
	await get_tree().create_timer(seconds, true, false, true).timeout
	_busy.erase(item)
	if is_instance_valid(item):
		item.material = before
	for c in kids:
		if is_instance_valid(c):
			c.use_parent_material = false


## Presses a thing flat and lets it spring back. Works on sprites and on buttons.
func squash(item: CanvasItem, amount := 0.2, seconds := 0.28) -> void:
	if not ("scale" in item):
		return
	if item is Control:
		item.pivot_offset = item.size / 2.0
	var rest: Vector2 = item.get_meta("feel_scale", item.scale)
	item.set_meta("feel_scale", rest)
	if item.has_meta("feel_tween") and item.get_meta("feel_tween").is_valid():
		item.get_meta("feel_tween").kill()
	item.scale = rest * Vector2(1.0 + amount, 1.0 - amount)
	var tw := item.create_tween().set_ignore_time_scale(true)
	tw.tween_property(item, "scale", rest, seconds).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	tw.finished.connect(item.remove_meta.bind("feel_scale"))  # it may turn around or grow before the next time
	item.set_meta("feel_tween", tw)


## Sparks, splinters, drops: change `color` to what the thing is made of.
func burst(at: Vector2, dir := Vector2.ZERO, power := 0.5, color := Color(1.0, 0.93, 0.78)) -> void:
	var p := CPUParticles2D.new()
	p.one_shot = true
	p.explosiveness = 1.0
	p.amount = int(lerpf(6, 26, power))
	p.lifetime = lerpf(0.22, 0.5, power)
	p.direction = dir if dir != Vector2.ZERO else Vector2.UP
	p.spread = 35.0 if dir != Vector2.ZERO else 180.0
	p.initial_velocity_min = 120.0 + power * 160.0
	p.initial_velocity_max = 260.0 + power * 420.0
	p.damping_min = 300.0
	p.damping_max = 700.0
	p.gravity = Vector2(0, 500)
	p.scale_amount_min = 4.0
	p.scale_amount_max = 7.0 + power * 6.0
	var shrink := Curve.new()
	shrink.add_point(Vector2(0, 1))
	shrink.add_point(Vector2(1, 0))
	p.scale_amount_curve = shrink
	p.color = color
	p.z_index = 50
	p.global_position = at
	get_tree().current_scene.add_child(p)
	p.emitting = true
	p.finished.connect(p.queue_free)


## A short word that jumps out of the world: a number, "Parried", a price.
func pop(text: String, at: Vector2, color := Color.WHITE, size := 22) -> void:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.7))
	l.add_theme_constant_override("outline_size", 6)
	l.z_index = 60
	get_tree().current_scene.add_child(l)
	l.global_position = at - l.get_minimum_size() / 2.0
	l.pivot_offset = l.get_minimum_size() / 2.0
	l.scale = Vector2.ONE * 0.4
	var tw := l.create_tween()
	tw.tween_property(l, "scale", Vector2.ONE, 0.12).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(l, "position:y", l.position.y - 34.0, 0.55).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw.tween_property(l, "modulate:a", 0.0, 0.18)
	tw.tween_callback(l.queue_free)


## Every press gets an answer, also when the answer is no.
func refuse(item: Node) -> void:
	if _sound():
		_sound().play("refuse")
	if not (item is CanvasItem) or item.has_meta("feel_no"):
		return
	item.set_meta("feel_no", true)
	var x: float = item.position.x
	var tw := item.create_tween()
	for d in [6.0, -5.0, 3.0, 0.0]:
		tw.tween_property(item, "position:x", x + d, 0.04)
	tw.tween_callback(func(): item.remove_meta("feel_no"))


func rumble(power: float) -> void:
	for pad in Input.get_connected_joypads():
		Input.start_joy_vibration(pad, power * 0.5, power, 0.05 + power * 0.15)


func _process(delta: float) -> void:
	var real := delta / maxf(_scale_used, 0.001)
	if _frozen > 0.0:
		_frozen -= real
		if _frozen <= 0.0:
			Engine.time_scale = _speed_before
	_scale_used = Engine.time_scale
	_time += real
	_trauma = maxf(0.0, _trauma - real * 1.7)
	_push = _push.lerp(Vector2.ZERO, 1.0 - exp(-real * 16.0))
	var power := _trauma * _trauma * shake_scale
	var offset := (Vector2(_noise.get_noise_2d(_time * 26.0, 0.0), _noise.get_noise_2d(0.0, _time * 26.0)) * 26.0 * power + _push * shake_scale)
	var roll := _noise.get_noise_2d(_time * 22.0, 90.0) * 0.045 * power
	_move_camera(offset, roll)


# the Sound of the kit, not something else with that name
func _sound() -> Node:
	var s := get_node_or_null("/root/Sound")
	return s if s and s.has_method("hush") else null


# Adds only the change, so a game that moves its own camera offset keeps working.
func _move_camera(offset: Vector2, roll: float) -> void:
	var c: Node = get_viewport().get_camera_2d()
	if c == null:
		c = get_viewport().get_camera_3d()
	if c != _camera:
		_camera = c
		_last_offset = Vector2.ZERO
		_last_roll = 0.0
	if c is Camera2D:
		c.offset += offset - _last_offset
		if not c.ignore_rotation:
			c.rotation += roll - _last_roll
	elif c is Camera3D:
		c.h_offset += (offset.x - _last_offset.x) * 0.01
		c.v_offset -= (offset.y - _last_offset.y) * 0.01
		c.rotation.z += roll - _last_roll
	_last_offset = offset
	_last_roll = roll
