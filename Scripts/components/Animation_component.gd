class_name AnimationComponent extends Node

@export var body: CharacterBody2D
@export var sprite: AnimatedSprite2D
var last_known_dir:= 0

func animate_sprite(submerge:bool,move_dir) -> void:
	if move_dir > 0 and last_known_dir == 1 and submerge:
		last_known_dir = 0
		sprite.play("turn_right")
	if  move_dir < 0 and last_known_dir == 0 and submerge:
		last_known_dir = 1
		sprite.play("turn_left")
