class_name AnimationComponent extends Node

@export var body: CharacterBody2D
@export var sprite: AnimatedSprite2D
var shader_white: float
var last_known_dir:= 0
var boosting: bool


func animate_sprite(submerge:bool,move_dir) -> void:
	sprite.sprite_frames.set_animation_speed("turn_left",30 * Global.time_scale)
	sprite.sprite_frames.set_animation_speed("turn_right",30 * Global.time_scale)
	if move_dir > 0 and last_known_dir == 1 and submerge:
		last_known_dir = 0
		sprite.play("turn_right")
	if  move_dir < 0 and last_known_dir == 0 and submerge:
		last_known_dir = 1
		sprite.play("turn_left")

func _on_sprite_animation_finished() -> void:
	#posible = true
	pass

func particles(delta,boosting) -> void:
	var water = body.water_particles
	body.boost_particles.emitting = bool(Global.time_scale-1)
	
	# Speed
	body.collision_particles.speed_scale = Global.time_scale
	water.speed_scale = Global.time_scale
	
	# Water
	water.position.x = -body.velocity.x/abs(body.velocity.x) * 61
	water.emitting = body.submerge
	water.scale_amount_max = clamp(abs(body.velocity.x) * 0.1 / Global.time_scale, 0, 55)
	water.initial_velocity_min = clamp(abs(body.velocity.x) * 0.1 / Global.time_scale, 0, 676)
	
	# Boosting
	
	if boosting:
		body.boost_particles_2.emitting = true
		shader_white = move_toward(shader_white, 1.0, 10.0 * delta)
		sprite.material.set_shader_parameter("white_val", shader_white)
	else:
		shader_white = move_toward(shader_white, 0.0, 1.0 * delta)
		sprite.material.set_shader_parameter("white_val", shader_white)

func collision_particles() -> void:
	body.collision_particles.emitting = true
