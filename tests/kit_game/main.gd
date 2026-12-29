extends Node2D
# Uses every part of the kit once.

var hero := Polygon2D.new()
var foe := Foe.new()


class Foe extends Node2D:
	var hp := 30

	func _draw() -> void:
		draw_circle(Vector2.ZERO, 34.0, Color("c8553d"))


func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("0f1626"))
	for part in [[0, 250, "18233b"], [250, 460, "2b3d60"], [460, 720, "8a94a8"]]:
		var band := ColorRect.new()
		band.position = Vector2(0, part[0])
		band.size = Vector2(1280, part[1] - part[0])
		band.color = Color(part[2])
		band.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(band)
	hero.polygon = PackedVector2Array([Vector2(-24, -60), Vector2(24, -60), Vector2(30, 0), Vector2(-30, 0)])
	hero.color = Color("f2d398")
	hero.position = Vector2(380, 460)
	hero.name = "Player"
	add_child(hero)
	foe.position = Vector2(640, 426)
	add_child(foe)
	var camera := Camera2D.new()
	camera.position = Vector2(640, 360)
	add_child(camera)
	Look.grade(Color("1b2440"), Color("ffd9a0"), 0.3)
	Sound.place("rain")
	Sound.music("night")
	Talk.cast = {"YOU": {"node": hero, "pitch": 0.9, "color": Color("f2d398")}, "GUARD": {"node": foe, "pitch": 0.6, "color": Color("e08a70")}}
	await get_tree().create_timer(0.5).timeout
	var last := await Talk.say("res://guard.txt")
	print("TALK ENDED AT ", last)


func _process(_delta: float) -> void:
	if Talk.busy:
		return
	if Input.is_action_just_pressed("attack") and foe.hp > 0:
		foe.hp -= 1
		Feel.hit(foe, 0.8 if foe.hp % 4 == 0 else 0.35, Vector2.RIGHT)
	if Input.is_action_just_pressed("dance"):
		Feel.refuse(hero)
