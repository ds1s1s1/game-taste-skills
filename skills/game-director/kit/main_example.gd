extends Node2D
# One room and one figure, so that there is something to look at from the first minute. Replace it with your game.

var hero := CharacterBody2D.new()


func _ready() -> void:
	Stage.dark(self, Color("7a80a4"))
	var room := Stage.room(self, Rect2(0, 0, 1400, 760), {"floor": "boards", "wall": "plaster", "colors": [Color("8a5d42"), Color("ad7a55"), Color("7d8aa3")]})
	Stage.thing(room, "lamp", Vector2(240, 220))
	Stage.thing(room, "table", Vector2(760, 330), {"color": Color("8a5a3a")})
	Stage.thing(room, "candle", Vector2(760, 331), {"lift": 62.0})
	Stage.air(self, Rect2(0, 0, 1400, 760), "dust")

	hero.name = "Player"
	hero.position = Vector2(480, 420)
	hero.motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	var shape := CollisionShape2D.new()
	shape.shape = CapsuleShape2D.new()
	shape.shape.radius = 16.0
	shape.shape.height = 40.0
	shape.rotation = PI / 2.0
	hero.add_child(shape)
	hero.add_child(Figure.make({"build": "coat", "head": "hat", "hold": "lantern", "main": Color("3d5a80"), "second": Color("ee9b4d")}))
	Stage.light(hero, Vector2(0, -40), Color("ffcf8a"), 300.0, {"energy": 0.8})
	room.add_child(hero)
	Look.follow(hero, 1.5, Rect2(-28, -160, 1456, 960))
	Look.grade(Color("1b2440"), Color("ffe2b8"), 0.35)


func _physics_process(delta: float) -> void:
	var want := Input.get_vector("move_left", "move_right", "move_up", "move_down") * 260.0
	hero.velocity = hero.velocity.move_toward(want, (2600.0 if want != Vector2.ZERO else 3400.0) * delta)
	hero.move_and_slide()
