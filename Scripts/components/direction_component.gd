class_name DirectionComponent extends Node2D

@export var body: CharacterBody2D
@export var collision_particles: CPUParticles2D
@export var movement_component: MovementComponent

func read_direction() -> void:
	global_position = body.global_position + body.velocity.normalized()*100

func wall_collision() -> void:
	print(body.velocity)
	movement_component.wall_collision(-body.velocity)

func enemy_collision() -> void:
	collision_particles.emitting = true
	movement_component.enemy_collision(-body.velocity)
