class_name Figure
extends Node2D
## A person or a creature without an artist, drawn by code with its feet at the origin. It walks when its parent moves,
## breathes when it stands, blinks, and looks where it goes.
##   var body := Figure.make({"build": "coat", "head": "hat", "main": Color("3d5a80"), "second": Color("ee6c4d"), "hold": "lantern", "height": 96})
##   add_child(body)                    the parent is what moves; keep the collision shape there
##   body.look(direction)               only when it should look somewhere else than it walks
##   await body.act("swing", dir)       swing, stab, lunge, cast, give, hurt, fall, rise, jump, nod, shake_head
##   body.sit = true;  body.mood = "sad"      calm, glad, sad, angry, afraid, asleep
## build: coat robe slim round broad child beast ghost     head: bare hair long bun cap hat hood helmet horns lamp skull
## hold: blade axe spear staff torch lantern cup tray book broom gun shield
## Two figures must differ as black shapes: change build, head and height, not only the color.

# A lamp in the hand must not burn the colors out: people take half of the light, and more of the dark (Stage.lift).
const SKIN := "shader_type canvas_item;
void light() { LIGHT = vec4(COLOR.rgb * LIGHT_COLOR.rgb * LIGHT_ENERGY * 0.45, LIGHT_COLOR.a); }"
const HOLDS := ["", "blade", "axe", "spear", "staff", "torch", "lantern", "cup", "tray", "book", "broom", "gun", "shield"]

@export var build := "coat"
@export var head := "hair"
@export var hold := ""
@export var main := Color("3d5a80")
@export var second := Color("ee6c4d")
@export var skin := Color("e0ac85")
@export var hair := Color("3a2a22")
@export var eyes := Color("15121a")
@export var height := 92.0
@export var ink := Color(0.07, 0.06, 0.09)
@export var line := 2.0
@export var pace := 1.0
@export var mood := "calm"
@export var sit := false
@export var shadow := true

var _face := Vector2(0.4, 1.0)   # where it looks; y > 0 is toward the player
var _want := Vector2(0.4, 1.0)
var _last := Vector2.INF
var _speed := 0.0
var _step := 0.0
var _t := randf() * 10.0
var _blink := 2.0
var _lag := Vector2.ZERO
var _arm := 0.0                  # how far the front hand is thrown out, -1 (wound up) to 1
var _arm_dir := Vector2.RIGHT
var _lean := 0.0
var _down := 0.0                 # 1 is lying on the floor
var _lift := 0.0
var _nod := Vector2.ZERO
var _busy: Tween
static var _lit: ShaderMaterial  # one for all


func _init() -> void:
	if _lit == null:
		_lit = ShaderMaterial.new()
		_lit.shader = Shader.new()
		_lit.shader.code = SKIN
	material = _lit


static func make(look: Dictionary) -> Figure:
	var f := Figure.new()
	for k in look:
		f.set(k, look[k])
	return f


func look(dir: Vector2) -> void:
	if dir.length() > 0.01:
		_want = dir.normalized()


func act(what: String, dir := Vector2.ZERO) -> void:
	if dir != Vector2.ZERO:
		look(dir)
		_arm_dir = dir.normalized()
	else:
		_arm_dir = _want
	if _busy:
		_busy.kill()
	_busy = create_tween()
	var side := signf(_arm_dir.x) if absf(_arm_dir.x) > 0.1 else 1.0
	match what:
		"swing", "stab", "cast", "give", "lunge":
			var slow := 0.09 if what in ["swing", "stab"] else 0.2
			_busy.tween_property(self, "_arm", -0.7, slow).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
			_busy.parallel().tween_property(self, "_lean", -0.12 * side, slow)
			_busy.tween_property(self, "_arm", 1.0, 0.07).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
			_busy.parallel().tween_property(self, "_lean", (0.34 if what == "lunge" else 0.2) * side, 0.07)
			_busy.tween_interval(0.6 if what == "give" else 0.07)
			_busy.tween_property(self, "_arm", 0.0, 0.2).set_trans(Tween.TRANS_QUAD)
			_busy.parallel().tween_property(self, "_lean", 0.0, 0.2)
		"hurt":
			_busy.tween_property(self, "_lean", -0.38 * side, 0.05)
			_busy.tween_property(self, "_lean", 0.0, 0.28).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		"fall":
			_busy.tween_property(self, "_down", 1.0, 0.38).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		"rise":
			_busy.tween_property(self, "_down", 0.0, 0.5).set_trans(Tween.TRANS_QUAD)
		"jump":
			_busy.tween_property(self, "_lift", height * 0.4, 0.18).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
			_busy.tween_property(self, "_lift", 0.0, 0.16).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
		"nod":
			for i in 2:
				_busy.tween_property(self, "_nod", Vector2(0, height * 0.045), 0.13)
				_busy.tween_property(self, "_nod", Vector2.ZERO, 0.15)
		"shake_head":
			for i in 4:
				_busy.tween_property(self, "_nod", Vector2(height * 0.03 * (1 if i % 2 == 0 else -1), 0), 0.09)
			_busy.tween_property(self, "_nod", Vector2.ZERO, 0.09)
		_:
			push_error("Figure: cannot act '%s'" % what)
			_busy.tween_interval(0.01)
	await _busy.finished


func _process(delta: float) -> void:
	_t += delta * pace
	var stage := get_node_or_null("/root/Stage")
	if stage and stage.has_method("lift"):
		var l: float = stage.lift()
		self_modulate = Color(l, l, l, self_modulate.a)
	if _last == Vector2.INF:
		_last = global_position
	var moved := (global_position - _last) / maxf(delta, 0.0001)
	_last = global_position
	if moved.length() > 4000.0:  # it was put somewhere else, it did not walk there
		moved = Vector2.ZERO
	_speed = lerpf(_speed, moved.length(), 1.0 - exp(-14.0 * delta))
	if moved.length() > 12.0 and (_busy == null or not _busy.is_running()):
		_want = moved.normalized()
	_step += _speed * delta / (height * 0.19)
	_lag = _lag.lerp(-moved * 0.035, 1.0 - exp(-9.0 * delta)).limit_length(height * 0.16)
	_face = _face.lerp(_want, 1.0 - exp(-16.0 * delta))
	_blink -= delta
	if _blink < -0.11:
		_blink = randf_range(1.6, 5.0)
	queue_redraw()


func _draw() -> void:
	var h := height
	var walk := clampf(_speed / (h * 1.2), 0.0, 1.0)
	var bob := absf(sin(_step)) * h * 0.045 * walk + sin(_t * 2.1) * h * 0.008
	var ghost := build == "ghost"
	if shadow:
		var fade := 0.34 * (1.0 - _lift / h)
		_oval(Vector2(0, 0), Vector2(h * _wide() * 0.72 + _down * h * 0.2, h * 0.075), Color(0, 0, 0, fade), false)
	var side := 1.0 if _face.x >= 0.0 else -1.0
	draw_set_transform(Vector2(0, -_lift - _down * h * 0.08), (_lean + _down * 1.45 * -side), Vector2.ONE)
	if ghost:
		bob += sin(_t * 1.7) * h * 0.03 + h * 0.06
	var low := h * 0.3 if sit else 0.0
	var hip := Vector2(0, -h * (0.2 if build in ["round", "child"] else 0.24) + low * 0.5 - bob)
	var neck := Vector2(_lean * h * 0.1, -h * (0.62 if build == "child" else 0.7) + low - bob)
	var top := neck + Vector2(_face.x * h * 0.02, -h * 0.13) + _nod
	var back := _face.y < -0.35

	# legs
	if not ghost and build != "robe" and not sit:
		for i in 2:
			var s := -1.0 if i == 0 else 1.0
			var swing := sin(_step + PI * i) * walk
			var foot := Vector2(s * h * _wide() * 0.32 + swing * h * 0.12 * _face.x, -maxf(0.0, -cos(_step + PI * i)) * walk * h * 0.07)
			_limb(hip + Vector2(s * h * _wide() * 0.28, 0), foot + Vector2(0, -h * 0.015), h * 0.085, main.darkened(0.45))
			_oval(foot + Vector2(_face.x * h * 0.02, -h * 0.02), Vector2(h * 0.062, h * 0.034), main.darkened(0.62), true)
	if back:
		_draw_arms(neck, h, walk, side)
	if back or hold == "":
		pass
	_draw_far_hand(neck, h, walk, side)
	_draw_body(hip, neck, h)
	_draw_head(top, h, back)
	if not back:
		_draw_arms(neck, h, walk, side)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _wide() -> float:
	return {"coat": 0.23, "robe": 0.25, "slim": 0.16, "round": 0.34, "broad": 0.32, "child": 0.21, "beast": 0.38, "ghost": 0.24}.get(build, 0.23)


func _draw_body(hip: Vector2, neck: Vector2, h: float) -> void:
	var w := h * _wide()
	var breath := sin(_t * 2.1) * h * 0.006
	var hem := {"coat": -0.13, "robe": -0.015, "ghost": -0.1}.get(build, -0.2) * h as float
	if sit:
		hem = -h * 0.06
	var shoulder := w * {"broad": 1.05, "beast": 1.1, "round": 0.66, "robe": 0.62, "ghost": 0.6, "child": 0.72}.get(build, 0.82) as float
	var belly := w * {"round": 1.25, "beast": 0.78, "broad": 0.82, "slim": 0.8}.get(build, 0.88) as float
	var foot := w * {"coat": 1.18, "robe": 1.35, "ghost": 1.1, "slim": 0.78, "broad": 0.7, "beast": 0.55}.get(build, 0.95) as float
	var mid := hip.lerp(neck, 0.35)
	var left := [neck + Vector2(-shoulder * 0.55, 0), neck + Vector2(-shoulder, h * 0.055), mid + Vector2(-belly - breath, 0) + _lag * 0.3, Vector2(-foot, hem) + _lag]
	var right := [Vector2(foot, hem) + _lag, mid + Vector2(belly + breath, 0) + _lag * 0.3, neck + Vector2(shoulder, h * 0.055), neck + Vector2(shoulder * 0.55, 0)]
	var bottom := []
	if build in ["ghost", "robe", "coat"]:
		for i in range(1, 6):
			var x := lerpf(-foot, foot, i / 6.0)
			var deep := (0.05 if build == "ghost" else 0.018) * h
			bottom.append(Vector2(x, hem + (deep if i % 2 == 0 else -deep) + sin(_t * 3.0 + i) * deep * 0.4) + _lag)
	var p := _smooth(PackedVector2Array(left + bottom + right), true)
	var tones := PackedColorArray()
	for v in p:
		tones.append(main.lightened(0.1).lerp(main.darkened(0.34), clampf(0.5 + v.x / (w * 2.6) + (v.y + h * 0.4) / (h * 1.7), 0.0, 1.0)))
	_fill(p, tones)
	var front := _face.x * w * 0.45
	if _face.y > -0.35:
		match build:
			"coat":
				draw_line(neck + Vector2(front * 0.6, h * 0.04), Vector2(front, hem - h * 0.01) + _lag, main.darkened(0.5), maxf(1.5, h * 0.016), true)
				_shape([neck + Vector2(front * 0.6 - w * 0.4, h * 0.01), neck + Vector2(front * 0.6, h * 0.15), neck + Vector2(front * 0.6 + w * 0.4, h * 0.01)], second)
			"robe", "broad", "slim", "child":
				var y := mid.y + h * 0.05
				_shape([Vector2(-belly * 0.98, y), Vector2(belly * 0.98, y), Vector2(belly * 1.0, y + h * 0.045), Vector2(-belly * 1.0, y + h * 0.045)], second)
			"round":
				_oval(mid + Vector2(front, h * 0.03), Vector2(w * 0.72, h * 0.15), second, false)
	if build == "ghost":
		return
	_oval(neck + Vector2(_face.x * w * 0.1, h * 0.012), Vector2(shoulder * 0.62, h * 0.032), second.darkened(0.1), false)


func _draw_head(at: Vector2, h: float, back: bool) -> void:
	var r := h * (0.145 if build == "child" else 0.12)
	var turn := Vector2(_face.x * r * 0.42, clampf(_face.y, -0.6, 1.0) * r * 0.16)
	var tone := skin if build != "ghost" else main.lightened(0.45)
	if head == "long":
		_shape(_smooth(PackedVector2Array([at + Vector2(-r * 1.15, -r * 0.4), at + Vector2(-r * 1.25, r * 1.7) + _lag * 0.6, at + Vector2(-r * 0.62, r * 1.8) + _lag * 0.6, at + Vector2(-r * 0.6, r * (1.8 if back else 0.5)),
			at + Vector2(r * 0.6, r * (1.8 if back else 0.5)), at + Vector2(r * 0.62, r * 1.8) + _lag * 0.6, at + Vector2(r * 1.25, r * 1.7) + _lag * 0.6, at + Vector2(r * 1.15, -r * 0.4)]), true), hair.darkened(0.15))
	if head == "bun":
		_oval(at + Vector2(-turn.x * 1.6, -r * 1.2), Vector2(r * 0.5, r * 0.46), hair, true)
	if head == "hood":
		_shape(_smooth(PackedVector2Array([at + Vector2(-r * 1.25, r * 1.1), at + Vector2(-r * 1.3, -r * 0.5), at + Vector2(-turn.x * 0.7, -r * 1.65), at + Vector2(r * 1.3, -r * 0.5), at + Vector2(r * 1.25, r * 1.1)]), true), main.darkened(0.12))
	if head == "horns":
		for s in [-1.0, 1.0]:
			_shape([at + Vector2(s * r * 0.55, -r * 0.6), at + Vector2(s * r * 1.5, -r * 1.2), at + Vector2(s * r * 1.35, -r * 2.1), at + Vector2(s * r * 0.95, -r * 1.2), at + Vector2(s * r * 0.2, -r * 0.9)], second)
	if head == "lamp":
		_shape([at + Vector2(-r * 0.85, r * 0.8), at + Vector2(-r, -r * 0.9), at + Vector2(r, -r * 0.9), at + Vector2(r * 0.85, r * 0.8)], second.lightened(0.35 + sin(_t * 7.0) * 0.06))
		_shape([at + Vector2(-r * 1.2, -r * 0.9), at + Vector2(0, -r * 1.8), at + Vector2(r * 1.2, -r * 0.9)], main.darkened(0.3))
		return
	if head == "hood":
		_oval(at + Vector2(turn.x * 0.6, r * 0.08), Vector2(r * 0.92, r * 0.98), Color(0.05, 0.05, 0.08) if not back else main.darkened(0.12), false)
	else:
		_oval(at, Vector2(r, r * 1.06), Color("dcd6c4") if head == "skull" else tone, true)
	if head in ["hair", "long", "bun"]:
		if back:
			_oval(at, Vector2(r * 1.06, r * 1.1), hair, true)
		else:
			_shape(_smooth(PackedVector2Array([at + Vector2(-r * 1.08, r * 0.15), at + Vector2(-r * 1.1, -r * 0.7), at + Vector2(-r * 0.1, -r * 1.35), at + Vector2(r * 1.1, -r * 0.7), at + Vector2(r * 1.08, r * 0.15),
				at + Vector2(r * 0.55 + turn.x, -r * 0.42), at + Vector2(-r * 0.2 + turn.x, -r * 0.3), at + Vector2(-r * 0.7 + turn.x, -r * 0.5)]), true), hair)
	if not back:
		_draw_face(at + turn, r)
	match head:
		"cap":
			_shape(_smooth(PackedVector2Array([at + Vector2(-r * 1.1, -r * 0.25), at + Vector2(-r * 0.9, -r * 1.15), at + Vector2(r * 0.9, -r * 1.15), at + Vector2(r * 1.1, -r * 0.25)]), false), second)
			_shape([at + Vector2(turn.x * 1.4 - r * 0.9, -r * 0.42), at + Vector2(turn.x * 1.4 + r * 0.9, -r * 0.42), at + Vector2(turn.x * 2.4 + r * 0.7, -r * 0.1), at + Vector2(turn.x * 2.4 - r * 0.7, -r * 0.1)], second.darkened(0.25))
		"hat":
			_oval(at + Vector2(0, -r * 0.62), Vector2(r * 1.75, r * 0.4), main.darkened(0.28), true)
			_shape([at + Vector2(-r * 0.92, -r * 0.66), at + Vector2(-r * 0.76, -r * 1.7), at + Vector2(r * 0.76, -r * 1.7), at + Vector2(r * 0.92, -r * 0.66)], main.darkened(0.2))
			_shape([at + Vector2(-r * 0.92, -r * 0.66), at + Vector2(-r * 0.88, -r * 0.95), at + Vector2(r * 0.88, -r * 0.95), at + Vector2(r * 0.92, -r * 0.66)], second)
		"helmet":
			_shape(_smooth(PackedVector2Array([at + Vector2(-r * 1.15, r * 0.7), at + Vector2(-r * 1.15, -r * 0.8), at + Vector2(0, -r * 1.35), at + Vector2(r * 1.15, -r * 0.8), at + Vector2(r * 1.15, r * 0.7)]), true), second.lerp(Color("9aa3ad"), 0.5))
			if not back:
				_shape([at + turn + Vector2(-r * 0.75, -r * 0.2), at + turn + Vector2(r * 0.75, -r * 0.2), at + turn + Vector2(r * 0.6, r * 0.16), at + turn + Vector2(-r * 0.6, r * 0.16)], Color(0.05, 0.05, 0.08))


func _draw_face(at: Vector2, r: float) -> void:
	if head == "helmet":
		return
	var c := eyes
	var big := r * 0.15
	if head == "hood":
		c = second.lightened(0.4)
	if head == "skull":
		big = r * 0.27
	var shut := _blink < 0.0 or mood == "asleep" or _down > 0.9
	for s in [-1.0, 1.0]:
		var e := at + Vector2(s * r * 0.4, -r * 0.02)
		if shut:
			draw_line(e + Vector2(-big, big * 0.4), e + Vector2(big, big * 0.4), c, maxf(1.2, r * 0.09), true)
		else:
			_oval(e, Vector2(big, big * (1.7 if mood == "afraid" else 1.25)), c, false)
		var tilt := {"angry": 0.5, "sad": -0.45, "afraid": -0.55, "glad": -0.1}.get(mood, 0.0) as float
		if tilt != 0.0 and head != "hood":
			draw_line(e + Vector2(-s * big * 1.6, -r * 0.34 + tilt * r * 0.3), e + Vector2(s * big * 1.4, -r * 0.34 - tilt * r * 0.18), c, maxf(1.5, r * 0.1), true)
	if head == "hood" or head == "skull":
		return
	var m := at + Vector2(0, r * 0.52)
	match mood:
		"glad":
			draw_arc(m - Vector2(0, r * 0.14), r * 0.26, 0.3, PI - 0.3, 8, c, maxf(1.2, r * 0.09), true)
		"sad", "afraid":
			draw_arc(m + Vector2(0, r * 0.2), r * 0.22, PI + 0.4, TAU - 0.4, 8, c, maxf(1.2, r * 0.09), true)
		_:
			draw_line(m + Vector2(-r * 0.14, 0), m + Vector2(r * 0.14, 0), c, maxf(1.2, r * 0.08), true)


# the hand that holds nothing
func _draw_far_hand(neck: Vector2, h: float, walk: float, side: float) -> void:
	var at := neck + Vector2(-side * h * _wide() * 0.82, h * 0.08)
	var hand := at + Vector2(-side * h * 0.03 - sin(_step) * walk * h * 0.09 * _face.x, h * 0.21)
	if build == "ghost":
		hand += Vector2(0, sin(_t * 2.0) * h * 0.03)
	_limb(at, hand, h * 0.075, main.darkened(0.25))
	_oval(hand, Vector2.ONE * h * 0.034, skin if build != "beast" else main.darkened(0.3), true)


func _draw_arms(neck: Vector2, h: float, walk: float, side: float) -> void:
	var at := neck + Vector2(side * h * _wide() * 0.82, h * 0.08)
	var rest := at + Vector2(side * h * 0.05 + sin(_step) * walk * h * 0.08 * _face.x, h * 0.19)
	if hold in ["lantern", "torch", "cup", "tray", "book"]:
		rest = at + Vector2(side * h * 0.15, h * 0.1)
	var out := at + Vector2(_arm_dir.x, _arm_dir.y * 0.7) * h * 0.3
	var wound := at + Vector2(-_arm_dir.x * h * 0.1, -h * 0.16)
	var hand := rest.lerp(out, _arm) if _arm >= 0.0 else rest.lerp(wound, -_arm)
	var angle := lerp_angle(-PI / 2.0 + side * 0.5, _arm_dir.angle(), _arm) if _arm >= 0.0 else -PI / 2.0 - side * 0.9 * -_arm
	if not back_hold():
		_draw_hold(hand, angle, h, side)
	_limb(at, hand, h * 0.08, main.darkened(0.1))
	_oval(hand, Vector2.ONE * h * 0.038, skin if build != "beast" else main.darkened(0.2), true)
	if back_hold():
		_draw_hold(hand, angle, h, side)


func back_hold() -> bool:
	return hold in ["cup", "tray", "book", "shield", "lantern"]


func _draw_hold(at: Vector2, angle: float, h: float, side: float) -> void:
	var d := Vector2.from_angle(angle)
	var n := d.orthogonal()
	match hold:
		"blade":
			_shape([at + d * h * 0.06 + n * h * 0.022, at + d * h * 0.46 + n * h * 0.016, at + d * h * 0.54, at + d * h * 0.46 - n * h * 0.016, at + d * h * 0.06 - n * h * 0.022], Color("dfe6ec"))
			_limb(at + d * h * 0.06 - n * h * 0.07, at + d * h * 0.06 + n * h * 0.07, h * 0.03, second)
			_limb(at - d * h * 0.05, at + d * h * 0.05, h * 0.03, Color("4a3426"))
		"axe":
			_limb(at - d * h * 0.1, at + d * h * 0.4, h * 0.032, Color("6b4a30"))
			_shape([at + d * h * 0.28, at + d * h * 0.24 + n * side * h * 0.17, at + d * h * 0.44 + n * side * h * 0.17, at + d * h * 0.4], Color("b9c2ca"))
		"spear", "staff", "broom":
			_limb(at - d * h * 0.32, at + d * h * 0.52, h * 0.028, Color("7a5636"))
			if hold == "spear":
				_shape([at + d * h * 0.5 + n * h * 0.035, at + d * h * 0.68, at + d * h * 0.5 - n * h * 0.035], Color("dfe6ec"))
			elif hold == "staff":
				_oval(at + d * h * 0.56, Vector2.ONE * h * 0.06, second.lightened(0.3), true)
			else:
				_shape([at - d * h * 0.28 + n * h * 0.03, at - d * h * 0.5 + n * h * 0.1, at - d * h * 0.5 - n * h * 0.1, at - d * h * 0.28 - n * h * 0.03], Color("c9a35c"))
		"torch":
			_limb(at - Vector2(0, -h * 0.05), at + Vector2(side * h * 0.03, -h * 0.17), h * 0.036, Color("6b4a30"))
			var f := at + Vector2(side * h * 0.035, -h * 0.2)
			var w := sin(_t * 11.0) * h * 0.012
			_shape([f + Vector2(-h * 0.045, 0), f + Vector2(-h * 0.03 + w, -h * 0.08), f + Vector2(w * 2.0, -h * 0.17), f + Vector2(h * 0.035 + w, -h * 0.07), f + Vector2(h * 0.045, 0)], Color("ffb347"), false)
			_oval(f + Vector2(0, -h * 0.03), Vector2(h * 0.022, h * 0.035), Color("fff1c4"), false)
		"lantern":
			var l := at + Vector2(sin(_step) * h * 0.02 - _lag.x * 0.2, h * 0.11)
			draw_arc(l + Vector2(0, -h * 0.055), h * 0.05, PI, TAU, 8, ink, 2.0, true)
			_shape([l + Vector2(-h * 0.045, -h * 0.05), l + Vector2(h * 0.045, -h * 0.05), l + Vector2(h * 0.055, h * 0.055), l + Vector2(-h * 0.055, h * 0.055)], Color("ffd98a"))
			_limb(l + Vector2(-h * 0.05, -h * 0.055), l + Vector2(h * 0.05, -h * 0.055), h * 0.022, Color("4a4038"))
			_limb(l + Vector2(-h * 0.055, h * 0.06), l + Vector2(h * 0.055, h * 0.06), h * 0.022, Color("4a4038"))
		"cup", "tray":
			if hold == "tray":
				_oval(at + Vector2(0, -h * 0.03), Vector2(h * 0.15, h * 0.035), Color("8a6a4a"), true)
			_shape([at + Vector2(-h * 0.04, -h * 0.11), at + Vector2(h * 0.04, -h * 0.11), at + Vector2(h * 0.03, -h * 0.035), at + Vector2(-h * 0.03, -h * 0.035)], Color("efe7d6"))
			for i in 2:
				var s := fposmod(_t * 0.5 + i * 0.5, 1.0)
				draw_circle(at + Vector2(sin(_t * 2.0 + i * 3.0) * h * 0.02, -h * 0.12 - s * h * 0.12), h * 0.018 * (1.0 + s), Color(1, 1, 1, 0.3 * (1.0 - s)))
		"book":
			_shape([at + Vector2(-h * 0.08, -h * 0.07), at + Vector2(0, -h * 0.05), at + Vector2(h * 0.08, -h * 0.07), at + Vector2(h * 0.08, h * 0.03), at + Vector2(0, h * 0.05), at + Vector2(-h * 0.08, h * 0.03)], Color("e9dfc8"))
			draw_line(at + Vector2(0, -h * 0.05), at + Vector2(0, h * 0.05), ink, 1.5, true)
		"gun":
			_limb(at, at + d * h * 0.2, h * 0.045, Color("3a3d44"))
			_limb(at, at + Vector2(-side * h * 0.01, h * 0.05), h * 0.04, Color("4a3426"))
		"shield":
			_shape(_smooth(PackedVector2Array([at + Vector2(-h * 0.11, -h * 0.13), at + Vector2(h * 0.11, -h * 0.13), at + Vector2(h * 0.1, h * 0.06), at + Vector2(0, h * 0.17), at + Vector2(-h * 0.1, h * 0.06)]), false), second)
			_oval(at, Vector2.ONE * h * 0.03, second.lightened(0.4), true)


# ---- shapes ----

func _limb(a: Vector2, b: Vector2, w: float, c: Color) -> void:
	if line > 0.0:
		draw_line(a, b, ink, w + line * 2.0, true)
		draw_circle(a, w / 2.0 + line, ink)
		draw_circle(b, w / 2.0 + line, ink)
	draw_line(a, b, c, w, true)
	draw_circle(a, w / 2.0, c)
	draw_circle(b, w / 2.0, c)


func _oval(at: Vector2, half: Vector2, c: Color, edge: bool) -> void:
	var p := PackedVector2Array()
	for i in 22:
		p.append(at + Vector2(cos(TAU * i / 22.0) * half.x, sin(TAU * i / 22.0) * half.y))
	draw_colored_polygon(p, c)
	if edge and line > 0.0:
		p.append(p[0])
		draw_polyline(p, ink, line, true)


func _shape(points, c: Color, edge := true) -> void:
	var p := PackedVector2Array(points)
	if Geometry2D.triangulate_polygon(p).is_empty():
		return
	draw_colored_polygon(p, c)
	if edge and line > 0.0:
		p.append(p[0])
		draw_polyline(p, ink, line, true)


func _fill(p: PackedVector2Array, tones: PackedColorArray) -> void:
	if Geometry2D.triangulate_polygon(p).is_empty():
		return
	draw_polygon(p, tones)
	if line > 0.0:
		var ring := p.duplicate()
		ring.append(p[0])
		draw_polyline(ring, ink, line, true)


# rounds the corners (one pass of Chaikin, or two)
func _smooth(p: PackedVector2Array, twice: bool) -> PackedVector2Array:
	for pass_ in (2 if twice else 1):
		var q := PackedVector2Array()
		for i in p.size():
			var a := p[i]
			var b := p[(i + 1) % p.size()]
			q.append(a.lerp(b, 0.25))
			q.append(a.lerp(b, 0.75))
		p = q
	return p
