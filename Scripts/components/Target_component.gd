class_name TargetComponent extends Node2D

@export var body: CharacterBody2D

func move_camera(faced: float,delta: float) -> void:
	position.x = lerp(position.x,faced * 50 * float(body.floater_3),2 * delta)
