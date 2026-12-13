class_name EnemyController
extends CharacterBody2D
@onready var audio_component: AudioComponent = $AudioComponent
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

func take_damage(value) -> void:
	Global.score += 5
	damage_particles.emitting = true
	health_component.lose_health(value)
	if health_component.health <= 0:
		queue_free()

func _physics_process(delta: float) -> void:
	velocity += Vector2(target.global_position - global_position).normalized() * speed * Global.time_scale * delta
	
	velocity -= Vector2(velocity.x * 35 , velocity.y * 35 ) * delta
	#velocity = clamp(velocity,Vector2(0,0),velocity.normalized() * 300 * Global.time_scale)
	move_and_slide()

func _exit_tree() -> void:
	Global.score += 20
	Global.current_enemy_count -= 1


func _on_enemy_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("player") or area.is_in_group("enemy"):
		damage_particles.emitting = true
		audio_component.play_sound(Global.streams["enemy_hit"])
		velocity += Vector2(global_position - area.global_position).normalized() * 10000 * Global.time_scale
