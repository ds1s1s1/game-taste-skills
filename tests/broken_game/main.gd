extends Node2D
# A game with one of every fault that playtest.py has to find. Do not fix it.

var player := Node2D.new()
var enemy: Dummy


func _ready() -> void:
	player.name = "Player"
	player.position = Vector2(300, 400)
	player.draw.connect(func(): player.draw_rect(Rect2(-18, -18, 36, 36), Color(0.37, 0.37, 0.4)))  # nearly the color of the floor
	add_child(player)
	add_to_group("stage_rooms")  # a place made with the kit, and nothing in it
	spawn()
	label("This help text is far too small to read", Vector2.ZERO).add_theme_font_size_override("font_size", 9)
	label("You can hardly see this line", Vector2(200, 160)).modulate = Color(0.36, 0.36, 0.36)
	var fast := label("This long sentence leaves the screen before anybody could have read it to the end", Vector2(200, 100))
	get_tree().create_timer(1.5).timeout.connect(fast.queue_free)
	var cut := label("The second half of this sentence does not fit into its box", Vector2(200, 220))
	cut.autowrap_mode = TextServer.AUTOWRAP_WORD
	cut.clip_text = true
	cut.size = Vector2(260, 26)
	var empty := label("", Vector2(800, 200))
	empty.size = Vector2(300, 80)
	empty.add_theme_stylebox_override("normal", StyleBoxFlat.new())


func label(words: String, at: Vector2) -> Label:
	var l := Label.new()
	l.text = words
	l.position = at
	add_child(l)
	return l


func spawn() -> void:
	enemy = Dummy.new()
	enemy.position = Vector2(500, 400)
	add_child(enemy)


func _process(delta: float) -> void:
	player.position.x += Input.get_axis("move_left", "move_right") * 200.0 * delta
	if Input.is_action_just_pressed("attack") and is_instance_valid(enemy):
		enemy.hp -= 1  # no sound, no flash, nothing
		if enemy.hp <= 0:
			enemy.queue_free()
			spawn.call_deferred()
