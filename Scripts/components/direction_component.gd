class_name DirectionComponent extends Node2D

@export var body: CharacterBody2D
@export var collision_particles: CPUParticles2D
@export var movement_component: MovementComponent

func read_direction() -> void:
	global_position = body.global_position + body.linear_velocity.normalized()*100

func wall_collision() -> void:
	collision_particles.emitting = true
	movement_component.wall_collision((body.global_position - global_position) * clamp(body.linear_velocity.length()*20,100,2000))

func ennemy_collision() -> void:
	collision_particles.emitting = true
	movement_component.ennemy_collision((body.global_position - global_position) * clamp(body.linear_velocity.length()*20,400,800))
