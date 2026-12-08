extends CharacterBody2D

@export var speed: float

var target: CharacterBody2D
@onready var health_component: HealthComponent = %HealthComponent

func _ready() -> void:
	health_component.set_health()
	Global.current_enemy_count += 1
	target = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	velocity = Vector2(target.global_position - global_position).normalized() * speed * Global.time_scale
	
	move_and_slide()

func take_damage(value) -> void:
	health_component.lose_health(value)
	if health_component.health <= 0:
		queue_free()

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	process_mode = PROCESS_MODE_ALWAYS

func _exit_tree() -> void:
	Global.current_enemy_count -= 1
