extends CharacterBody2D

@export var speed: float

var target: CharacterBody2D

func _ready() -> void:
	process_mode = PROCESS_MODE_DISABLED
	target = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	velocity = Vector2(target.global_position - global_position).normalized() * speed * Global.time_scale
	
	move_and_slide()

func take_damage() -> void:
	queue_free()

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	process_mode = PROCESS_MODE_ALWAYS
