class_name TargetComponent extends Node2D

@export var body: CharacterBody2D

func move_camera(faced: float,delta: float) -> void:
	print(position)
	position.x = lerp(position.x,faced * 50,2 * delta)
