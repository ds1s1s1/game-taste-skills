extends Node2D
# One place and one figure, so that there is something to look at from the first minute. Replace it with your game.

var hero := CharacterBody2D.new()


func _ready() -> void:
	var room := build_place()
	hero.name = "Player"
	hero.position = Vector2(240, 230)
	hero.motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	var shape := CollisionShape2D.new()
	shape.shape = CapsuleShape2D.new()
	shape.shape.radius = 16.0
	shape.shape.height = 40.0
	shape.rotation = PI / 2.0
	hero.add_child(shape)
	Stage.light(hero, Vector2(0, -40), Color("ffcf8a"), 300.0, {"energy": 0.8})
	room.add_child(hero)
	Look.follow(hero, 1.35, Rect2(-28, -158, 936, 586))


func _physics_process(delta: float) -> void:
	var want := Input.get_vector("move_left", "move_right", "move_up", "move_down") * 260.0
	hero.velocity = hero.velocity.move_toward(want, (2600.0 if want != Vector2.ZERO else 3400.0) * delta)
	hero.move_and_slide()
