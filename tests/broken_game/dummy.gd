class_name Dummy
extends Node2D

var hp := 5


func _draw() -> void:
	draw_rect(Rect2(-20, -20, 40, 40), Color.RED)
