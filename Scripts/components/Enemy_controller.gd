class_name EnemyController
extends CharacterBody2D

@onready var health_component: HealthComponent = %HealthComponent
@onready var damage_particles: CPUParticles2D = %take_damage
var target: CharacterBody2D
var speed: float
var type: Dictionary

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	speed = type["speed"]
	health_component.max_health = type["max_health"]
	health_component.set_health()
	Global.current_enemy_count += 1
	target = get_tree().get_first_node_in_group("player")
	print(speed)
	print(health_component.max_health)

func take_damage(value) -> void:
	damage_particles.emitting = true
	health_component.lose_health(value)
	if health_component.health <= 0:
		queue_free()

func _physics_process(delta: float) -> void:
	velocity = Vector2(target.global_position - global_position).normalized() * speed * Global.time_scale
	
	move_and_slide()

func _exit_tree() -> void:
	Global.current_enemy_count -= 1
