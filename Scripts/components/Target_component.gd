class_name TargetComponent extends Node2D

@export var body: CharacterBody2D

func move_camera(move_dir: float,delta: float) -> void:
	position.x = lerp(position.x,move_dir*200,2*delta)
