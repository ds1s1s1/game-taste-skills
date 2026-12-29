extends Node
## Places without an artist: floors, walls, light, weather and things, all drawn by code. Add as an autoload named "Stage".
##   Stage.room(self, Rect2(0, 0, 1600, 900), {"floor": "boards", "wall": "plaster", "colors": [Color("5b3a29"), Color("7a4f35"), Color("39424e")]})
##   Stage.ground(self, Rect2(...), "tiles", Color("2c3e50"), Color("34495e"), {"wear": 0.7})
##   Stage.wall(self, Rect2(...), "brick", Color("6b4238"), {"height": 90})     solid; the rectangle is what it covers of the floor
##   Stage.thing(self, "lamp", Vector2(300, 400), {"light": Color("ffb454")})   see THINGS for all of them. Also: color, second, size, wide, solid,
##                                                                              and lift: how high above its place it lies, for a cup on a counter
##   Stage.light(self, at, Color("ffb454"), 320.0, {"flicker": 0.2})            Stage.dark(self, Color("7a80a4")) first, or no light will show
##   Stage.air(self, Rect2(...), "dust")                                        dust, rain, snow, steam, embers, leaves, motes
## One style for the whole game, set once before you build anything:
##   Stage.ink = Color("1a1020");  Stage.line = 3.0     outlines; 0 is a cut-paper look
## Everything stands on its feet: put things and people under one node with y_sort_enabled, and who stands lower is in front. room() returns such a node.

const FLOORS := ["boards", "tiles", "stone", "earth", "grass", "carpet", "metal", "water", "brick", "plaster", "panel"]
const THINGS := ["table", "counter", "crate", "barrel", "shelf", "locker", "bench", "stool", "bed", "lamp", "candle", "plant", "tree", "bush", "rock", "pillar",
	"sign", "rug", "window", "door", "fence", "grave", "puddle", "grass", "stove", "kettle", "cup", "book", "papers", "bones", "statue", "banner"]

var ink := Color(0.07, 0.06, 0.09)
var line := 2.0
var _night: CanvasModulate

const GROUND := "
shader_type canvas_item;
uniform int kind = 0;
uniform vec4 a : source_color = vec4(0.3, 0.2, 0.15, 1.0);
uniform vec4 b : source_color = vec4(0.4, 0.28, 0.2, 1.0);
uniform float size = 1.0;
uniform float wear = 0.5;
uniform float face = 0.0;
varying vec2 p;
float h(vec2 v) {  // whole numbers only: the usual sin() trick tears on some cards
	ivec2 i = ivec2(round(v));
	uint k = uint(i.x) * 374761393u + uint(i.y) * 668265263u;
	k = (k ^ (k >> 13u)) * 1274126177u;
	return float((k ^ (k >> 16u)) & 65535u) / 65535.0;
}
float n(vec2 v) {
	vec2 i = floor(v), f = fract(v);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h(i), h(i + vec2(1.0, 0.0)), f.x), mix(h(i + vec2(0.0, 1.0)), h(i + vec2(1.0, 1.0)), f.x), f.y);
}
const mat2 TURN = mat2(vec2(0.8, 0.6), vec2(-0.6, 0.8));
float fbm(vec2 v) {
	v += vec2(n(v * 0.9 + 31.0), n(v * 0.9 + 57.0)) * 1.4;
	float s = n(v) * 0.5;
	v = TURN * v * 2.03; s += n(v) * 0.26;
	v = TURN * v * 2.01; s += n(v) * 0.15;
	v = TURN * v * 2.02; return s + n(v) * 0.09;
}
void vertex() { p = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy; }
vec3 cell(vec2 q, vec2 s, float shift) {  // tone of the cell, distance to its edge, row
	float row = floor(q.y / s.y);
	float x = q.x + mod(row, 2.0) * s.x * shift + (shift > 0.6 ? h(vec2(row, 3.0)) * s.x : 0.0);
	vec2 id = vec2(floor(x / s.x), row);
	vec2 f = vec2(fract(x / s.x), fract(q.y / s.y)) * s;
	return vec3(h(id), min(min(f.x, s.x - f.x), min(f.y, s.y - f.y)), row);
}
void fragment() {
	vec2 q = p / size;
	float tone = 0.5, gap = 9.0, shine = 0.0;
	if (kind == 0) { vec3 c = cell(q, vec2(210.0, 30.0), 0.7); tone = c.x * 0.75 + n(vec2(q.x * 0.02, q.y * 0.45 + c.x * 90.0)) * 0.45 - 0.1; gap = c.y; }
	else if (kind == 1) { vec3 c = cell(q, vec2(52.0), 0.0); tone = 0.35 + c.x * 0.3 + n(q * 0.05) * 0.15; gap = c.y; shine = smoothstep(9.0, 2.0, c.y) * 0.12; }
	else if (kind == 2) {
		vec2 g = q / 78.0, i = floor(g); float d1 = 9.0, d2 = 9.0; float id = 0.0;
		for (int y = -1; y <= 1; y++) for (int x = -1; x <= 1; x++) {
			vec2 o = i + vec2(float(x), float(y));
			float d = length(o + 0.2 + 0.6 * vec2(h(o), h(o + 40.0)) - g);
			if (d < d1) { d2 = d1; d1 = d; id = h(o + 9.0); } else if (d < d2) d2 = d;
		}
		tone = id * 0.6 + n(q * 0.08) * 0.35; gap = (d2 - d1) * 40.0;
	}
	else if (kind == 3) { tone = fbm(q * 0.012) * 0.9 + step(0.965, h(floor(q / 7.0))) * 0.35; }
	else if (kind == 4) { float s = n(vec2(q.x * 0.35, q.y * 0.07)); tone = fbm(q * 0.01) * 0.75 + smoothstep(0.62, 0.9, s) * 0.35; }
	else if (kind == 5) { vec2 w = abs(fract(q / 64.0) - 0.5); tone = 0.3 + step(w.x + w.y, 0.36) * 0.35 - step(w.x + w.y, 0.2) * 0.3 + h(floor(q / 2.0)) * 0.12; }
	else if (kind == 6) { vec3 c = cell(q, vec2(120.0, 96.0), 0.5); tone = 0.3 + c.x * 0.2 + n(vec2(q.x * 0.01, q.y * 0.6)) * 0.2; gap = c.y; vec2 r = abs(mod(q, vec2(60.0, 96.0)) - vec2(30.0, 10.0)); shine = step(length(r), 3.0) * 0.3; }
	else if (kind == 7) {
		vec2 w = q * 0.018 + vec2(n(q * 0.01 + TIME * 0.15), n(q * 0.01 - TIME * 0.12 + 5.0)) * 0.9;
		float c = abs(n(w * 2.0 + TIME * 0.12) - n(w * 2.0 - TIME * 0.1 + 11.0));
		tone = fbm(q * 0.006 + TIME * 0.02) * 0.7; shine = smoothstep(0.09, 0.0, c) * 0.35;
	}
	else if (kind == 8) { vec3 c = cell(q, vec2(46.0, 18.0), 0.5); tone = c.x * 0.8 + n(q * 0.1) * 0.2; gap = c.y * 1.3; }
	else if (kind == 9) { tone = 0.3 + fbm(q * 0.02) * 0.6; gap = 9.0 - 9.0 * smoothstep(0.03, 0.0, abs(fbm(q * 0.009 + 30.0) - 0.62)) * wear; }
	else { float x = mod(q.x, 58.0); tone = 0.45 + n(vec2(floor(q.x / 58.0) * 9.0 + q.x * 0.3, q.y * 0.015)) * 0.3; gap = min(x, 58.0 - x); }
	vec3 c = mix(a.rgb, b.rgb, clamp(tone, 0.0, 1.0));
	c *= mix(0.55, 1.0, smoothstep(0.6, 2.6, gap));
	c += shine * (b.rgb + 0.25);
	float stain = smoothstep(0.52, 0.75, fbm(q * 0.0055 + 60.0));
	if (kind != 7) c *= 1.0 - stain * wear * 0.45;
	if (face > 0.0) c *= mix(1.12, 0.62, pow(UV.y, 1.4));
	COLOR = vec4(c, a.a) * COLOR;
}"

var _shader: Shader
var _glow: GradientTexture2D


func room(parent: Node, area: Rect2, look := {}) -> Node2D:
	var c: Array = look.get("colors", [Color("4a3328"), Color("5e4233"), Color("3c4350")])
	var high: float = look.get("height", 130.0)
	var thick: float = look.get("thick", 28.0)
	ground(parent, area, look.get("floor", "boards"), c[0], c[1], look)
	var people := Node2D.new()
	people.name = "OnTheFloor"
	people.y_sort_enabled = true
	people.add_to_group("stage_rooms")  # the playtester counts what stands in view
	parent.add_child(people)
	var w: String = look.get("wall", "plaster")
	wall(people, Rect2(area.position.x - thick, area.position.y - thick, area.size.x + thick * 2.0, thick), w, c[2], {"height": high})
	wall(people, Rect2(area.position.x - thick, area.position.y, thick, area.size.y), w, c[2], {"height": high})
	wall(people, Rect2(area.end.x, area.position.y, thick, area.size.y), w, c[2], {"height": high})
	wall(people, Rect2(area.position.x - thick, area.end.y, area.size.x + thick * 2.0, thick), w, c[2], {"height": 14.0})
	return people


func ground(parent: Node, area: Rect2, kind := "boards", dark_tone := Color("4a3328"), light_tone := Color("5e4233"), look := {}) -> Polygon2D:
	var f := _surface(area, kind, dark_tone, light_tone, look)
	f.name = "Floor"
	f.z_index = look.get("z", -10)
	parent.add_child(f)
	return f


## `area` is the part of the floor it stands on. Its front rises `height` pixels above the lower edge of that area.
func wall(parent: Node, area: Rect2, kind := "plaster", color := Color("3c4350"), look := {}) -> Node2D:
	var high: float = look.get("height", 90.0)
	var w := StaticBody2D.new()
	w.name = "Wall"
	w.position = Vector2(area.position.x, area.end.y)
	var top := Polygon2D.new()
	top.polygon = _box(Rect2(0, -area.size.y - high, area.size.x, area.size.y))
	top.color = color.darkened(0.62)
	w.add_child(top)
	w.add_child(_surface(Rect2(0, -high, area.size.x, high), kind, color.darkened(0.12), color.lightened(0.08), look, 1.0))
	var lip := Line2D.new()
	lip.points = [Vector2(0, -high), Vector2(area.size.x, -high)]
	lip.width = 3.0
	lip.default_color = color.lightened(0.3)
	w.add_child(lip)
	if look.get("solid", true):
		var s := CollisionShape2D.new()
		s.shape = RectangleShape2D.new()
		s.shape.size = area.size
		s.position = Vector2(area.size.x / 2.0, -area.size.y / 2.0)
		w.add_child(s)
		var o := LightOccluder2D.new()
		o.occluder = OccluderPolygon2D.new()
		o.occluder.polygon = _box(Rect2(2, -area.size.y - high + 2, area.size.x - 4, area.size.y))
		w.add_child(o)
	parent.add_child(w)
	return w


## Nobody walks out of this area. For a street or a forest, which has no walls of its own.
func edge(parent: Node, area: Rect2) -> StaticBody2D:
	var body := StaticBody2D.new()
	for side in [[Vector2.RIGHT, area.position.x], [Vector2.LEFT, -area.end.x], [Vector2.DOWN, area.position.y], [Vector2.UP, -area.end.y]]:
		var line_ := CollisionShape2D.new()
		line_.shape = WorldBoundaryShape2D.new()
		line_.shape.normal = side[0]
		line_.shape.distance = side[1]
		body.add_child(line_)
	parent.add_child(body)
	return body


func thing(parent: Node, kind: String, at: Vector2, look := {}) -> Node2D:
	if kind not in THINGS:
		push_error("Stage: no thing called '%s'. There are: %s" % [kind, ", ".join(THINGS)])
	var t := Thing.new()
	t.add_to_group("stage_things")
	t.kind = kind
	t.name = kind.capitalize().replace(" ", "")
	t.position = at
	t.main = look.get("color", Thing.USUAL.get(kind, Color("7a5638")))
	t.second = look.get("second", t.main.lightened(0.25))
	t.size = look.get("size", 1.0)
	t.wide = look.get("wide", 0.0)
	t.lift = look.get("lift", 0.0)
	t.ink = ink
	t.line = line
	t.seed_ = hash(at)
	if kind in ["rug", "puddle"]:
		t.z_index = -1  # it lies on the floor, under everything that stands
	parent.add_child(t)
	var foot: Vector2 = t.foot()
	if look.get("solid", t.lift == 0.0) and foot != Vector2.ZERO:
		var body := StaticBody2D.new()
		var s := CollisionShape2D.new()
		s.shape = RectangleShape2D.new()
		s.shape.size = foot
		s.position.y = -foot.y / 2.0
		body.add_child(s)
		t.add_child(body)
	if look.has("light") or kind in ["lamp", "candle", "stove"]:
		light(t, t.glow_at(), look.get("light", Color("ffb454")), look.get("reach", 340.0 if kind == "lamp" else 180.0) * t.size, {"energy": look.get("energy", 1.3), "flicker": 0.0 if kind == "lamp" else 0.25})
	return t


func light(parent: Node, at: Vector2, color := Color("ffb454"), reach := 300.0, look := {}) -> PointLight2D:
	if _glow == null:
		_glow = GradientTexture2D.new()
		_glow.gradient = Gradient.new()
		_glow.gradient.offsets = PackedFloat32Array([0.0, 0.25, 0.6, 1.0])
		_glow.gradient.colors = PackedColorArray([Color.WHITE, Color(0.62, 0.62, 0.62), Color(0.16, 0.16, 0.16), Color.BLACK])
		_glow.fill = GradientTexture2D.FILL_RADIAL
		_glow.fill_from = Vector2(0.5, 0.5)
		_glow.fill_to = Vector2(1.0, 0.5)
		_glow.width = 256
		_glow.height = 256
	var l := Lamp.new()
	l.texture = _glow
	l.position = at
	l.color = color
	l.texture_scale = reach / 128.0
	l.energy = look.get("energy", 1.3)
	l.shadow_enabled = look.get("shadows", false)
	l.shadow_filter = Light2D.SHADOW_FILTER_PCF5
	l.flicker = look.get("flicker", 0.0)
	parent.add_child(l)
	return l


## Turns the ambient light down to this color. Lights only show in the dark. It multiplies: give floor and walls the colors they have by day.
func dark(parent: Node, color := Color("7078a0")) -> CanvasModulate:
	_night = CanvasModulate.new()
	_night.color = color
	parent.add_child(_night)
	return _night


## How much brighter people are than the dark place they stand in, as on a stage. Figure uses it.
func lift() -> float:
	return clampf(0.62 / maxf(_night.color.get_luminance(), 0.01), 1.0, 1.5) if is_instance_valid(_night) else 1.0


func air(parent: Node, area: Rect2, kind := "dust", look := {}) -> CPUParticles2D:
	var e := CPUParticles2D.new()
	var many := {"dust": 0.00004, "motes": 0.00003, "rain": 0.00035, "snow": 0.00012, "steam": 0.00003, "embers": 0.00005, "leaves": 0.000025}
	e.amount = clampi(int(area.get_area() * many.get(kind, 0.00004) * float(look.get("much", 1.0))), 4, 700)
	e.position = area.get_center()
	e.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	e.emission_rect_extents = area.size / 2.0
	e.lifetime = 6.0
	e.preprocess = 6.0
	e.gravity = Vector2.ZERO
	e.spread = 180.0
	e.initial_velocity_min = 4.0
	e.initial_velocity_max = 14.0
	e.scale_amount_min = 1.5
	e.scale_amount_max = 3.5
	e.color = look.get("color", {"rain": Color(0.7, 0.8, 1.0, 0.35), "snow": Color(1, 1, 1, 0.8), "embers": Color("ff9a3c"), "leaves": Color("a8662e"), "steam": Color(1, 1, 1, 0.10)}.get(kind, Color(1.0, 0.95, 0.8, 0.35)))
	e.z_index = 50
	var fade := Gradient.new()
	fade.offsets = PackedFloat32Array([0.0, 0.2, 0.8, 1.0])
	fade.colors = PackedColorArray([Color(1, 1, 1, 0), Color.WHITE, Color.WHITE, Color(1, 1, 1, 0)])
	e.color_ramp = fade
	match kind:
		"rain":
			e.lifetime = 0.6
			e.preprocess = 1.0
			e.direction = Vector2(-0.12, 1)
			e.spread = 1.0
			e.initial_velocity_min = 900.0
			e.initial_velocity_max = 1100.0
			e.texture = _bar(2, 26)
			e.scale_amount_min = 0.7
			e.scale_amount_max = 1.2
			e.particle_flag_align_y = false
		"snow", "leaves":
			e.direction = Vector2(0.3, 1)
			e.spread = 25.0
			e.initial_velocity_min = 25.0
			e.initial_velocity_max = 60.0
			e.angular_velocity_max = 90.0
			e.scale_amount_max = 6.0 if kind == "leaves" else 4.0
		"embers", "steam":
			e.direction = Vector2.UP
			e.spread = 25.0
			e.initial_velocity_min = 15.0
			e.initial_velocity_max = 45.0
			if kind == "steam":
				e.lifetime = 3.0
				e.texture = _soft()
				e.scale_amount_min = 0.5
				e.scale_amount_max = 1.4
	parent.add_child(e)
	return e


func _surface(area: Rect2, kind: String, dark_tone: Color, light_tone: Color, look: Dictionary, face := 0.0) -> Polygon2D:
	if kind not in FLOORS:
		push_error("Stage: no surface called '%s'. There are: %s" % [kind, ", ".join(FLOORS)])
	if _shader == null:
		_shader = Shader.new()
		_shader.code = GROUND
	var f := Polygon2D.new()
	f.polygon = _box(area)
	f.uv = PackedVector2Array([Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)])
	f.texture = _bar(1, 1)
	var m := ShaderMaterial.new()
	m.shader = _shader
	m.set_shader_parameter("kind", maxi(0, FLOORS.find(kind)))
	m.set_shader_parameter("a", dark_tone)
	m.set_shader_parameter("b", light_tone)
	m.set_shader_parameter("size", look.get("size", 1.0))
	m.set_shader_parameter("wear", look.get("wear", 0.5))
	m.set_shader_parameter("face", face)
	f.material = m
	return f


func _box(r: Rect2) -> PackedVector2Array:
	return PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])


func _bar(w: int, h: int) -> ImageTexture:
	var i := Image.create(w, h, false, Image.FORMAT_RGBA8)
	i.fill(Color.WHITE)
	return ImageTexture.create_from_image(i)


func _soft() -> GradientTexture2D:
	var g := GradientTexture2D.new()
	g.gradient = Gradient.new()
	g.gradient.colors = PackedColorArray([Color.WHITE, Color(1, 1, 1, 0)])
	g.fill = GradientTexture2D.FILL_RADIAL
	g.fill_from = Vector2(0.5, 0.5)
	g.fill_to = Vector2(1.0, 0.5)
	return g


class Lamp extends PointLight2D:
	var flicker := 0.0
	var _full := 0.0
	var _t := randf() * 100.0

	func _process(delta: float) -> void:
		if flicker <= 0.0:
			return
		if _full == 0.0:
			_full = energy
		_t += delta
		energy = _full * (1.0 - flicker * (0.5 + 0.5 * sin(_t * 9.0) * sin(_t * 13.7 + 2.0) * sin(_t * 4.1)))


## One object, drawn with its feet at the origin.
class Thing extends Node2D:
	const USUAL := {"plant": Color("4f7a4a"), "tree": Color("3f6b4a"), "bush": Color("4a7550"), "grass": Color("5f8a4e"), "rock": Color("6d7280"), "pillar": Color("8a8578"), "statue": Color("8f9196"),
		"locker": Color("5c7080"), "grave": Color("7b8088"), "rug": Color("8a3b3b"), "window": Color("2b3350"), "stove": Color("3a3d44"), "kettle": Color("8c99a6"), "cup": Color("e8e0d0"), "book": Color("8c3b3b"),
		"papers": Color("e6dcc3"), "bones": Color("d9d2bf"), "banner": Color("8a2f3c"), "puddle": Color(0.35, 0.5, 0.6, 0.45), "candle": Color("e9dfc3")}
	var kind := "crate"
	var main := Color.BROWN
	var second := Color.WHITE
	var size := 1.0
	var wide := 0.0
	var lift := 0.0
	var ink := Color.BLACK
	var line := 2.0
	var seed_ := 0

	func foot() -> Vector2:
		var f: Vector2 = {"table": Vector2(120, 44), "counter": Vector2(200, 40), "crate": Vector2(54, 34), "barrel": Vector2(46, 28), "shelf": Vector2(110, 26), "locker": Vector2(46, 26), "bench": Vector2(120, 24),
			"bed": Vector2(84, 130), "tree": Vector2(34, 22), "rock": Vector2(64, 34), "pillar": Vector2(54, 32), "stove": Vector2(80, 44), "statue": Vector2(56, 34), "grave": Vector2(48, 18), "fence": Vector2(120, 10),
			"lamp": Vector2(18, 12), "bush": Vector2(56, 24)}.get(kind, Vector2.ZERO)
		if wide > 0.0 and f != Vector2.ZERO:
			f.x = wide
		return f * size

	func glow_at() -> Vector2:
		return Vector2(0, {"lamp": -118.0, "candle": -26.0, "stove": -22.0, "window": -70.0}.get(kind, -40.0)) * size - Vector2(0, lift)

	func _draw() -> void:
		draw_set_transform(Vector2(0, -lift), 0.0, Vector2.ONE * size)
		var r := RandomNumberGenerator.new()
		r.seed = seed_
		var f := foot() / size
		match kind:
			"table":
				_shadow(f.x)
				for x in [-f.x * 0.42, f.x * 0.42 - 8.0]:
					_block(x, 0, 8, 6, 40, main.darkened(0.25))
				_block(-f.x / 2.0, -36, f.x, f.y, 9, main)
			"counter":
				_shadow(f.x)
				_block(-f.x / 2.0, 0, f.x, f.y, 52, main)
				for i in int(f.x / 40.0):
					_face(Rect2(-f.x / 2.0 + 8 + i * 40.0, -44, 26, 36), main.darkened(0.14), 1.0)
				_block(-f.x / 2.0 - 5, -50, f.x + 10, f.y + 4, 7, second)
			"crate":
				_shadow(54)
				_block(-27, 0, 54, 34, 40, main)
				draw_line(Vector2(-24, -4), Vector2(24, -36), main.darkened(0.3), 5.0, true)
				_face(Rect2(-27, -40, 54, 6), main.lightened(0.1), 1.0)
				_face(Rect2(-27, -6, 54, 6), main.lightened(0.1), 1.0)
			"barrel", "pillar":
				var high := 56.0 if kind == "barrel" else 170.0
				_shadow(56)
				if kind == "pillar":
					_block(-32, 0, 64, 32, 12, main.darkened(0.1))
					draw_set_transform(Vector2(0, -18 * size - lift), 0.0, Vector2.ONE * size)
				_can(46.0 if kind == "barrel" else 48.0, high, main, kind == "barrel")
				if kind == "pillar":
					_block(-32, -high + 6, 64, 24, 14, second)
			"shelf":
				_shadow(f.x)
				_block(-f.x / 2.0, 0, f.x, 26, 130, main)
				for row in 3:
					var y := -122.0 + row * 40.0
					_face(Rect2(-f.x / 2.0 + 6, y, f.x - 12, 34), main.darkened(0.55), 0.0)
					var x := -f.x / 2.0 + 10
					while x < f.x / 2.0 - 18:
						var w := r.randf_range(6, 16)
						var tall := r.randf_range(14, 28)
						if r.randf() < 0.85:
							_face(Rect2(x, y + 34 - tall, w, tall), Color.from_hsv(fposmod(second.h + r.randf_range(-0.12, 0.12), 1.0), 0.45, r.randf_range(0.45, 0.8)), 1.0)
						x += w + r.randf_range(1, 5)
			"locker":
				_shadow(46)
				_block(-23, 0, 46, 26, 118, main)
				_face(Rect2(-18, -112, 36, 106), main.lightened(0.07), 1.0)
				for i in 3:
					draw_line(Vector2(-9, -100 + i * 6), Vector2(9, -100 + i * 6), main.darkened(0.5), 2.0)
				draw_circle(Vector2(12, -56), 2.5, second.lightened(0.3))
			"bench":
				_shadow(f.x)
				for x in [-f.x * 0.42, f.x * 0.42 - 7.0]:
					_block(x, 0, 7, 8, 22, main.darkened(0.35))
				_block(-f.x / 2.0, -20, f.x, 22, 6, main)
			"stool":
				_shadow(30)
				for x in [-11.0, 7.0]:
					_block(x, 0, 4, 4, 28, main.darkened(0.3))
				draw_set_transform(Vector2(0, -26 * size - lift), 0.0, Vector2.ONE * size)
				_can(32, 6, main, false)
			"bed":
				_shadow(84)
				_block(-42, 0, 84, 120, 22, main)
				_block(-38, -20, 76, 108, 6, second)
				_blob([Vector2(-27, -72), Vector2(27, -72), Vector2(24, -90), Vector2(-24, -90)], second.lightened(0.5))
			"lamp":
				_shadow(26)
				_block(-9, 0, 18, 10, 6, main.darkened(0.3))
				draw_line(Vector2(0, -8), Vector2(0, -112), ink, 7.0 + line)
				draw_line(Vector2(0, -8), Vector2(0, -112), main.darkened(0.2), 6.0)
				_blob([Vector2(-10, -132), Vector2(10, -132), Vector2(18, -106), Vector2(-18, -106)], Color("ffe9b8"))
			"candle":
				_blob([Vector2(-4, 0), Vector2(4, 0), Vector2(4, -16), Vector2(-4, -15)], main)
				_blob([Vector2(-3, -18), Vector2(3, -18), Vector2(0, -29)], Color("ffd27a"), 0.0)
			"plant":
				_shadow(34)
				for i in 9:
					var a := lerpf(-1.25, 1.25, i / 8.0) + r.randf_range(-0.1, 0.1)
					var tip := Vector2(sin(a) * 38, -30 - cos(a) * r.randf_range(34, 52))
					var side := Vector2(cos(a), sin(a)) * 6.0
					_blob([Vector2(0, -26), Vector2(0, -26).lerp(tip, 0.55) + side, tip, Vector2(0, -26).lerp(tip, 0.55) - side], main.lightened(0.12 * (i % 3)))
				_blob([Vector2(-15, -28), Vector2(15, -28), Vector2(11, 0), Vector2(-11, 0)], Color("9c5a3c"))
			"tree", "bush":
				var up := -96.0 if kind == "tree" else -20.0
				_shadow(80)
				if kind == "tree":
					_blob([Vector2(-10, 0), Vector2(-7, -80), Vector2(7, -80), Vector2(12, 0)], Color("5a4030"))
				for i in 7:
					var a := TAU * i / 6.0
					var c := Vector2(cos(a) * 34, sin(a) * 22 + up) if i < 6 else Vector2(0, up - 8)
					draw_circle(c, 27.0 + line, ink)
				for i in 7:
					var a := TAU * i / 6.0
					var c := Vector2(cos(a) * 34, sin(a) * 22 + up) if i < 6 else Vector2(0, up - 8)
					draw_circle(c, 27.0, main)
				for i in 6:
					draw_circle(Vector2(r.randf_range(-34, 20), up + r.randf_range(-30, 4)), r.randf_range(7, 14), main.lightened(0.13))
			"rock":
				_shadow(64)
				var top: Array = []
				for i in 8:
					var a := PI + PI * i / 7.0
					top.append(Vector2(cos(a) * 34, sin(a) * r.randf_range(30, 46)))
				_blob(top, main)
				_blob([top[1], top[3], top[4], Vector2(-4, -14), Vector2(-20, -8)], main.lightened(0.16), 0.0)
			"sign":
				_shadow(20)
				_block(-4, 0, 8, 6, 46, main.darkened(0.25))
				_block(-36, -40, 72, 4, 34, main)
				for i in 2:
					draw_line(Vector2(-26, -64 + i * 11), Vector2(22 - i * 14, -64 + i * 11), main.darkened(0.45), 3.0)
			"rug", "puddle":
				var w := wide if wide > 0.0 else 190.0
				if kind == "puddle":
					var ring: Array = []
					for i in 18:
						var a := TAU * i / 18.0
						ring.append(Vector2(cos(a) * w * 0.4, sin(a) * w * 0.15) * r.randf_range(0.75, 1.1))
					_blob(ring, main, 0.0)
					draw_line(Vector2(-w * 0.2, -4), Vector2(w * 0.05, -7), Color(1, 1, 1, 0.35), 2.0, true)
				else:
					_face(Rect2(-w / 2.0, -w * 0.5, w, w * 0.5), main, line)
					_face(Rect2(-w / 2.0 + 9, -w * 0.5 + 9, w - 18, w * 0.5 - 18), main.lightened(0.14), 0.0)
					_face(Rect2(-w / 2.0 + 15, -w * 0.5 + 15, w - 30, w * 0.5 - 30), main.darkened(0.12), 0.0)
			"window":
				_face(Rect2(-36, -112, 72, 84), Color("5a4634"), line)
				_face(Rect2(-30, -106, 60, 72), main, 0.0)
				_blob([Vector2(-30, -60), Vector2(10, -106), Vector2(24, -106), Vector2(-30, -44)], second * Color(1, 1, 1, 0.35), 0.0)
				_face(Rect2(-2, -106, 4, 72), Color("5a4634"), 0.0)
				_face(Rect2(-30, -72, 60, 4), Color("5a4634"), 0.0)
				_block(-40, -24, 80, 6, 5, Color("6d5540"))
			"door":
				_face(Rect2(-38, -124, 76, 124), main.darkened(0.45), line)
				_face(Rect2(-31, -117, 62, 117), main, 1.0)
				_face(Rect2(-22, -106, 44, 38), main.darkened(0.15), 1.0)
				_face(Rect2(-22, -56, 44, 44), main.darkened(0.15), 1.0)
				draw_circle(Vector2(23, -58), 4.0, Color("d9b25f"))
			"fence":
				var x := -f.x / 2.0
				for y in [-32.0, -16.0]:
					_face(Rect2(-f.x / 2.0, y, f.x, 6), main.darkened(0.15), 1.0)
				while x < f.x / 2.0:
					_blob([Vector2(x, 0), Vector2(x, -42), Vector2(x + 6, -50), Vector2(x + 12, -42), Vector2(x + 12, 0)], main.lightened(r.randf_range(0.0, 0.1)))
					x += 24.0
			"grave":
				_shadow(48)
				var stone: Array = [Vector2(-22, 0), Vector2(-22, -46)]
				for i in 7:
					stone.append(Vector2(-cos(PI * i / 6.0) * 22, -46 - sin(PI * i / 6.0) * 20))
				stone.append(Vector2(22, 0))
				_blob(stone, main)
				for i in 3:
					draw_line(Vector2(-11, -44 + i * 9), Vector2(11 - i * 5, -44 + i * 9), main.darkened(0.4), 2.0)
			"grass":
				for i in 7:
					var x := r.randf_range(-13, 13)
					draw_line(Vector2(x, 0), Vector2(x * 1.5 + r.randf_range(-3, 3), r.randf_range(-20, -9)), main.lightened(r.randf_range(0.0, 0.25)), 3.0, true)
			"stove":
				_shadow(84)
				_block(-40, 0, 80, 44, 62, main)
				_face(Rect2(-24, -40, 48, 30), Color("1a0d0a"), 2.0)
				_blob([Vector2(-18, -12), Vector2(-12, -30), Vector2(-4, -20), Vector2(3, -36), Vector2(10, -20), Vector2(18, -12)], Color("ff9a3c"), 0.0)
				for x in [-18.0, 18.0]:
					_oval(Vector2(x, -86), Vector2(14, 6), main.darkened(0.4))
			"kettle":
				_shadow(28)
				_blob([Vector2(14, -14), Vector2(30, -28), Vector2(27, -31), Vector2(12, -22)], main.darkened(0.1))
				_blob([Vector2(-18, -2), Vector2(18, -2), Vector2(19, -12), Vector2(11, -27), Vector2(-11, -27), Vector2(-19, -12)], main)
				_oval(Vector2(0, -27), Vector2(9, 3.5), main.lightened(0.2))
				draw_arc(Vector2(0, -28), 14.0, PI, TAU, 14, ink, 4.0, true)
			"cup":
				_shadow(16)
				draw_arc(Vector2(9, -8), 5.0, -PI / 2.0, PI / 2.0, 8, main.darkened(0.15), 3.0, true)
				_blob([Vector2(-9, -15), Vector2(9, -15), Vector2(6, 0), Vector2(-6, 0)], main)
				_oval(Vector2(0, -15), Vector2(9, 3.2), second.darkened(0.45))
			"book":
				_block(-13, 0, 26, 18, 6, main)
				_face(Rect2(-12, -5, 24, 4), Color("e6dcc3"), 0.0)
			"papers":
				for i in 4:
					var at := Vector2(r.randf_range(-20, 20), r.randf_range(-12, 0))
					var turn := r.randf_range(-0.5, 0.5)
					var sheet: Array = [Vector2(-9, -6), Vector2(9, -6), Vector2(9, 6), Vector2(-9, 6)].map(func(v): return v.rotated(turn) + at)
					_blob(sheet, main.darkened(r.randf_range(0.0, 0.12)), 1.0)
			"bones":
				for i in 4:
					var at := Vector2(r.randf_range(-20, 20), r.randf_range(-12, 0))
					var way := Vector2.from_angle(r.randf() * TAU) * Vector2(12, 6)
					draw_line(at - way, at + way, ink, 5.0 + line, true)
					draw_line(at - way, at + way, main, 4.0, true)
				_blob([Vector2(-9, -6), Vector2(-10, -16), Vector2(0, -22), Vector2(10, -16), Vector2(9, -6), Vector2(4, 0), Vector2(-4, 0)], main)
				draw_circle(Vector2(-4, -11), 3.0, ink)
				draw_circle(Vector2(4, -11), 3.0, ink)
			"statue":
				_shadow(62)
				_block(-28, 0, 56, 34, 26, main.darkened(0.15))
				_blob([Vector2(-20, -47), Vector2(-15, -74), Vector2(-21, -92), Vector2(-15, -103), Vector2(15, -103), Vector2(21, -92), Vector2(15, -74), Vector2(20, -47)], main)
				_oval(Vector2(0, -113), Vector2(11, 13), main.lightened(0.1))
				for i in 4:
					draw_line(Vector2(-12 + i * 7, -98 + i * 3), Vector2(-15 + i * 10, -50), main.darkened(0.28), 2.0, true)
			"banner":
				_face(Rect2(-26, -150, 52, 6), Color("5a4634"), 1.0)
				_blob([Vector2(-22, -145), Vector2(22, -145), Vector2(22, -62), Vector2(0, -78), Vector2(-22, -62)], main)
				_blob([Vector2(0, -126), Vector2(9, -112), Vector2(0, -98), Vector2(-9, -112)], second, 0.0)
			_:
				_block(-20, 0, 40, 30, 40, main)

	# ---- shapes ----

	func _shadow(w: float) -> void:
		var pts := PackedVector2Array()
		for i in 20:
			pts.append(Vector2(cos(TAU * i / 20.0) * (w * 0.5 + 9.0) + 5.0, sin(TAU * i / 20.0) * maxf(7.0, w * 0.13)))
		draw_colored_polygon(pts, Color(0, 0, 0, 0.32))

	# a box seen from slightly above: `y` is where its front stands, `deep` how far it goes back
	func _block(x: float, y: float, w: float, deep: float, high: float, c: Color) -> void:
		var back := deep * 0.62
		if line > 0.0:
			draw_rect(Rect2(x, y - high - back, w, high + back).grow(line * 0.7), ink)
		_face(Rect2(x, y - high - back, w, back), c.lightened(0.17), 0.0)
		draw_polygon(PackedVector2Array([Vector2(x, y - high), Vector2(x + w, y - high), Vector2(x + w, y), Vector2(x, y)]), PackedColorArray([c, c.darkened(0.06), c.darkened(0.3), c.darkened(0.24)]))
		draw_line(Vector2(x, y - high), Vector2(x + w, y - high), c.lightened(0.34), 1.5)

	func _face(r: Rect2, c: Color, edge: float) -> void:
		draw_rect(r, c)
		if edge > 0.0:
			draw_rect(r, ink if edge > 1.0 else c.darkened(0.4), false, edge)

	func _blob(points: Array, c: Color, edge := -1.0) -> void:
		var p := PackedVector2Array(points)
		draw_colored_polygon(p, c)
		p.append(p[0])
		if edge < 0.0 and line > 0.0:
			draw_polyline(p, ink, line, true)

	func _oval(at: Vector2, half: Vector2, c: Color) -> void:
		var pts := PackedVector2Array()
		for i in 20:
			pts.append(at + Vector2(cos(TAU * i / 20.0) * half.x, sin(TAU * i / 20.0) * half.y))
		draw_colored_polygon(pts, c)
		if line > 0.0:
			pts.append(pts[0])
			draw_polyline(pts, ink, line * 0.7, true)

	func _can(w: float, high: float, c: Color, bands: bool) -> void:
		var half := w / 2.0
		var left := PackedVector2Array()
		var belly := 1.14 if bands else 1.0
		var side := [Vector2(-half, -high), Vector2(-half * belly, -high * 0.5), Vector2(-half, 0)]
		for i in 9:
			left.append(Vector2(-cos(PI * i / 8.0) * half, sin(PI * i / 8.0) * half * 0.34))
		var pts := PackedVector2Array([side[0], side[1]])
		pts.append_array(left)
		pts.append_array(PackedVector2Array([Vector2(half * belly, -high * 0.5), Vector2(half, -high)]))
		var tones := PackedColorArray()
		for p in pts:
			tones.append(c.lerp(c.darkened(0.42), clampf((p.x + half * 0.35) / w + 0.15, 0.0, 1.0)))
		draw_polygon(pts, tones)
		if line > 0.0:
			var ring := pts.duplicate()
			ring.append(pts[0])
			draw_polyline(ring, ink, line, true)
		if bands:
			for y in [-high * 0.76, -high * 0.22]:
				var hoop := PackedVector2Array()
				for i in 11:
					hoop.append(Vector2(-cos(PI * i / 10.0) * half * 1.07, y + sin(PI * i / 10.0) * half * 0.34))
				draw_polyline(hoop, c.darkened(0.55), 4.0, true)
		_oval(Vector2(0, -high), Vector2(half, half * 0.34), c.lightened(0.18))
