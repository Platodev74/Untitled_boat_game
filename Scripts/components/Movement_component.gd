class_name MovementComponent extends Node

@export var body: CharacterBody2D
@export var input_cmoponent: InputComponent

@export var speed := 1000.0
@export var buoyancy_force := 3000
@export var linear_damp := Vector2(750,150)


func update(delta: float,boosting:bool,direction:float,faced:float) -> void:
	if body == null or input_cmoponent == null:
		print("not BODY or INPUT_COMPONENT")
		return
	
	# Apply gravity
	body.velocity += body.get_gravity() * delta
	
	# Move
	body.velocity.x += direction * speed * 2 * delta
	body.velocity.y -= float(body.floater_3) * body.get_gravity().y * pow(abs(body.Floater_3.global_position.y/10),1) * delta
	
	body.velocity.x = move_toward(body.velocity.x, 0, linear_damp.x * delta)
	body.velocity.y = move_toward(body.velocity.y, 0, linear_damp.y * delta)
	body.velocity.x = sign(body.velocity.x) * clamp(abs(body.velocity.x), 0, 500)
	body.move_and_slide()

# Boost
func apply_boost(delta,boosting:bool) -> void:
	pass

# Collision
func wall_collision(force: Vector2) -> void:
	pass

func ennemy_collision(force: Vector2) -> void:
	pass
