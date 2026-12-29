extends CanvasLayer
## The light over the whole picture, and the way scenes change. Add as an autoload named "Look".
##   Look.grade(Color("1b2440"), Color("ffd9a0"))    dark parts lean to one color, bright parts to another
##   Look.set_to({"vignette": 0.5, "grain": 0.06})   any of the values below; add seconds to slide there
##   Look.style("tape")                              a whole look at once: see STYLES. Then grade it in your own colors
##   Look.follow(player, 1.6, Rect2(0, 0, 2400, 900))   the camera: zoom, and the area it may show. It looks ahead and comes along softly
##   await Look.go("res://rooms/2.tscn")             fades out, changes the scene, fades in
##   await Look.shut(0.4)   await Look.open(0.6)     the same in two halves, when the change is your own

const CODE := "
shader_type canvas_item;
uniform sampler2D screen : hint_screen_texture, repeat_disable, filter_linear_mipmap;
uniform vec4 shadows : source_color = vec4(0.10, 0.10, 0.16, 1.0);
uniform vec4 lights : source_color = vec4(1.0, 0.95, 0.88, 1.0);
uniform float strength = 0.35;
uniform float contrast = 1.06;
uniform float saturation = 1.0;
uniform float vignette = 0.28;
uniform float grain = 0.025;
uniform float exposure = 1.0;
uniform float glow = 0.2;
uniform float pixels = 0.0;
uniform float levels = 0.0;
uniform float lines = 0.0;
uniform float split = 0.0;
uniform float wobble = 0.0;
uniform float paper = 0.0;
uniform float shut = 0.0;
float rnd(vec2 v) { return fract(sin(dot(v, vec2(12.9898, 78.233))) * 43758.5453); }
void fragment() {
	vec2 at = SCREEN_UV;
	vec2 dot_size = SCREEN_PIXEL_SIZE * max(pixels, 1.0);
	at.x += (rnd(vec2(floor(at.y * 90.0), floor(TIME * 12.0))) - 0.5) * wobble * 0.006 * step(0.86, rnd(vec2(floor(TIME * 5.0), floor(at.y * 7.0))));
	if (pixels > 1.0) at = (floor(at / dot_size) + 0.5) * dot_size;
	vec3 c = textureLod(screen, at, 0.0).rgb;
	if (split > 0.0) {
		vec2 away = (at - 0.5) * split * 0.012;
		c.r = textureLod(screen, at + away, 0.0).r;
		c.b = textureLod(screen, at - away, 0.0).b;
	}
	c *= exposure;
	vec3 soft = textureLod(screen, at, 3.0).rgb * 0.45 + textureLod(screen, at, 5.0).rgb * 0.55;
	c += max(soft - 0.25, 0.0) * glow * 1.6;
	float l = dot(c, vec3(0.299, 0.587, 0.114));
	c = mix(vec3(l), c, saturation);
	vec3 toned = mix(c + shadows.rgb * (1.0 - l) * 0.35, c * lights.rgb, smoothstep(0.0, 0.8, l));
	c = mix(c, toned, strength);
	c = (c - 0.5) * contrast + 0.5;
	vec2 d = SCREEN_UV - 0.5;
	c *= 1.0 - vignette * smoothstep(0.12, 0.62, dot(d, d) * 1.6);
	c += (rnd(floor(FRAGCOORD.xy) + floor(TIME * 14.0) * 7.13) - 0.5) * grain;
	if (levels > 1.0) {
		float order = fract(dot(floor(SCREEN_UV / dot_size), vec2(0.5, 0.25))) - 0.375;
		c = floor(c * levels + 0.5 + order * 0.8) / levels;
	}
	c *= 1.0 - lines * 0.5 * step(0.5, fract(FRAGCOORD.y / 4.0));
	c *= 1.0 - paper * (0.35 * rnd(floor(FRAGCOORD.xy / 2.0)) + 0.25 * rnd(floor(FRAGCOORD.xy / vec2(19.0, 3.0))));
	COLOR = vec4(c * (1.0 - shut), 1.0);
}"

const STYLES := {
	"clean": {"glow": 0.15, "grain": 0.01, "vignette": 0.15},
	"dream": {"glow": 0.6, "grain": 0.02, "vignette": 0.35, "saturation": 1.1, "contrast": 0.95},
	"storybook": {"glow": 0.1, "paper": 0.35, "grain": 0.0, "vignette": 0.2, "saturation": 0.88},
	"print": {"glow": 0.0, "paper": 0.3, "levels": 6.0, "grain": 0.05, "saturation": 0.9, "contrast": 1.12},
	"pixel": {"glow": 0.12, "pixels": 4.0, "levels": 12.0, "grain": 0.0},
	"tape": {"glow": 0.35, "lines": 0.35, "split": 1.0, "wobble": 1.0, "grain": 0.1, "saturation": 0.8, "vignette": 0.45},
	"noir": {"glow": 0.3, "saturation": 0.0, "contrast": 1.3, "grain": 0.09, "vignette": 0.5},
	"cold": {"glow": 0.25, "saturation": 0.6, "contrast": 1.1, "grain": 0.05, "vignette": 0.45, "split": 0.35},
}

var _mat := ShaderMaterial.new()
var _camera: Camera2D
var _target: Node2D
var _ahead := Vector2.ZERO
var _was := Vector2.ZERO
var _moving := {}  # value: the Tween that changes it


func _ready() -> void:
	layer = 70  # over the world, under dialogue and menus
	process_mode = PROCESS_MODE_ALWAYS
	var s := Shader.new()
	s.code = CODE
	_mat.shader = s
	var r := ColorRect.new()
	r.material = _mat
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(r)
	hide()  # a game that never asks for a look keeps its own


func grade(shadows: Color, lights: Color, strength := 0.5, seconds := 0.0) -> void:
	set_to({"shadows": shadows, "lights": lights, "strength": strength}, seconds)


func style(called: String, seconds := 0.0) -> void:
	if not STYLES.has(called):
		push_error("Look: no style '%s'. There are: %s" % [called, ", ".join(STYLES.keys())])
		return
	set_to(STYLES[called], seconds)


func follow(who: Node2D, zoom := 1.5, area := Rect2()) -> Camera2D:
	if not is_instance_valid(_camera):
		_camera = Camera2D.new()
		_camera.process_priority = 100
		_camera.ignore_rotation = false  # Feel.shake tilts it a little
		_camera.ready.connect(_camera.make_current)  # the game may have a camera already
		(get_tree().current_scene if get_tree().current_scene else who.get_parent()).add_child.call_deferred(_camera)
	_target = who
	_was = who.global_position
	_ahead = Vector2.ZERO
	_camera.position = _was
	_camera.zoom = Vector2.ONE * zoom
	if area.has_area():
		_camera.limit_left = int(area.position.x)
		_camera.limit_top = int(area.position.y)
		_camera.limit_right = int(area.end.x)
		_camera.limit_bottom = int(area.end.y)
	return _camera


func _process(delta: float) -> void:
	if not is_instance_valid(_target) or not is_instance_valid(_camera) or not _camera.is_inside_tree() or get_tree().paused:
		return
	var speed := (_target.global_position - _was) / maxf(delta, 0.001)
	_was = _target.global_position
	_ahead = _ahead.lerp((speed * 0.28).limit_length(130.0 / _camera.zoom.x), 1.0 - exp(-2.2 * delta))
	_camera.global_position = _camera.global_position.lerp(_was + _ahead, 1.0 - exp(-7.0 * delta))


func set_to(values: Dictionary, seconds := 0.0) -> void:
	show()
	for k in values:
		if not CODE.contains(" %s " % k):
			push_error("Look: no value '%s'. There are: shadows lights strength exposure glow pixels levels lines split wobble paper vignette grain contrast saturation" % k)
			continue
		if _moving.has(k):  # the last wish wins
			_moving[k].kill()
			_moving.erase(k)
		if seconds <= 0.0:
			_mat.set_shader_parameter(k, values[k])
		else:
			var from = _mat.get_shader_parameter(k)
			if from == null:
				from = RenderingServer.shader_get_parameter_default(_mat.shader.get_rid(), k)
			if from == null:  # headless: there is no shader to ask
				from = values[k]
			_moving[k] = create_tween().set_ignore_time_scale(true)
			_moving[k].tween_method(func(v): _mat.set_shader_parameter(k, v), from, values[k], seconds)


func shut(seconds := 0.35) -> void:
	await _fade(1.0, seconds)


func open(seconds := 0.45) -> void:
	await _fade(0.0, seconds)


# waits for the picture itself: a clock beside it runs ahead when the game stutters, and the screen stays half dark
func _fade(to: float, seconds: float) -> void:
	set_to({"shut": to}, seconds)
	var tw: Tween = _moving.get("shut")
	while tw and tw.is_running():
		await get_tree().process_frame


func go(scene: String) -> void:
	await shut()
	get_tree().change_scene_to_file(scene)
	await get_tree().process_frame
	await open()
