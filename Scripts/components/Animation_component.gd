class_name AnimationComponent extends Node

@export var body: CharacterBody2D
@export var sprite: AnimatedSprite2D
var last_known_dir:= 0
var posible:= true

func animate_sprite(submerge:bool,move_dir) -> void:
	sprite.sprite_frames.set_animation_speed("turn_left",30 * Global.time_scale)
	sprite.sprite_frames.set_animation_speed("turn_right",30 * Global.time_scale)
	if move_dir > 0 and last_known_dir == 1 and submerge and posible:
		posible = false
		last_known_dir = 0
		sprite.play("turn_right")
	if  move_dir < 0 and last_known_dir == 0 and submerge and posible:
		posible = false
		last_known_dir = 1
		sprite.play("turn_left")

func _on_sprite_animation_finished() -> void:
	posible = true

func particles() -> void:
	var water = body.water_particles
	water.position.x = -body.velocity.x/abs(body.velocity.x) * 61
	water.emitting = body.submerge
	water.scale_amount_max = clamp(abs(body.velocity.x) * 0.1, 0, 55)
	water.initial_velocity_min = clamp(abs(body.velocity.x) * 0.1, 0, 676)
	
