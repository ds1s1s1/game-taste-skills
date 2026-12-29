extends Node2D
# Uses every part of the kit once.

var hero := Node2D.new()
var foe := Foe.new()


class Foe extends Node2D:
	var hp := 30
	var body := Figure.make({"build": "broad", "head": "helmet", "hold": "axe", "main": Color("6b4a3a"), "second": Color("b8433a"), "height": 112})

	func _ready() -> void:
		add_child(body)


func _ready() -> void:
	for file in DirAccess.get_files_at("res://"):  # the places a new project can start in
		if file.begins_with("place_") and file.ends_with(".gd"):
			var place: Node = load("res://" + file).new()
			add_child(place)
			if get_tree().get_nodes_in_group("stage_things").filter(place.is_ancestor_of).size() < 12:
				push_error(file + " is bare")
			place.free()
	Look.style("clean")
	Look.grade(Color("1b2440"), Color("ffd9a0"), 0.3)
	var layer := CanvasLayer.new()
	var wide := Label.new()  # two clear words in a label as large as the screen
	wide.name = "Wide"
	wide.text = "Press E"
	wide.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	wide.set_anchors_preset(Control.PRESET_TOP_WIDE)
	wide.custom_minimum_size.y = 200.0
	layer.add_child(wide)
	add_child(layer)
	Stage.dark(self, Color("8088a8"))
	var room := Stage.room(self, Rect2(0, 0, 1800, 760), {"floor": "stone", "wall": "brick", "colors": [Color("5d6470"), Color("767e8b"), Color("5a3a34")]})
	var x := 60.0
	for kind in Stage.THINGS:
		Stage.thing(room, kind, Vector2(x, 120 if Stage.THINGS.find(kind) % 2 == 0 else 700))
		x += 54.0
	for kind in ["dust", "rain", "snow", "steam", "embers", "leaves", "motes"]:
		Stage.air(self, Rect2(0, 0, 1800, 760), kind, {"much": 0.2})
	hero.name = "Player"
	hero.position = Vector2(500, 420)
	hero.add_child(Figure.make({"build": "coat", "head": "hat", "hold": "lantern", "main": Color("3d5a80"), "second": Color("ee9b4d")}))
	Stage.light(hero, Vector2(0, -40), Color("ffcf8a"), 300.0, {"flicker": 0.1, "shadows": true})
	room.add_child(hero)
	foe.position = Vector2(700, 420)
	room.add_child(foe)
	Look.follow(hero, 1.4, Rect2(0, -130, 1800, 900))
	Sound.place("rain")
	Sound.music("night")
	Talk.cast = {"YOU": {"node": hero, "pitch": 0.9, "color": Color("f2d398")}, "GUARD": {"node": foe, "pitch": 0.6, "color": Color("e08a70")}}
	await get_tree().create_timer(0.5).timeout
	var last := await Talk.say("res://guard.txt")
	print("TALK ENDED AT ", last)


func _process(delta: float) -> void:
	if Talk.busy:
		return
	hero.position += Input.get_vector("move_left", "move_right", "move_up", "move_down") * 260.0 * delta
	if Input.is_action_just_pressed("attack") and foe.hp > 0:
		foe.hp -= 1
		hero.get_child(0).act("swing", Vector2.RIGHT)
		foe.body.act("hurt", Vector2.LEFT)
		Feel.hit(foe, 0.8 if foe.hp % 4 == 0 else 0.35, Vector2.RIGHT)
		Feel.pop("Struck", foe.global_position)  # it starts small and grows: its size is the full one
	if Input.is_action_just_pressed("dash"):
		Feel.refuse(hero)
