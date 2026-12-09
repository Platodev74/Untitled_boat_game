extends CharacterBody2D

var target: CharacterBody2D


func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	
	move_and_slide()

func take_damage(value) -> void:
	damage_particles.emitting = true
	health_component.lose_health(value)
	if health_component.health <= 0:
		queue_free()

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	process_mode = PROCESS_MODE_ALWAYS

func _exit_tree() -> void:
	Global.current_enemy_count -= 1
