class_name MovementComponent extends Node

@export var body: CharacterBody2D
@export var input_cmoponent: InputComponent

@export var speed := 1000.0
@export var boost_force := 0
@export var rotate_factor := 2.0
@export var buoyancy_force := 3000
var linear_damp : Vector2
var angular_damp := 1


func update(delta: float,boosting:bool,direction:float,faced:float) -> void:
	if body == null or input_cmoponent == null:
		print("not BODY or INPUT_COMPONENT")
		return
	if body.submerge:
		linear_damp = Vector2(0.05,0.05)
	else :
		linear_damp = Vector2(0.025,0.025)
	
	apply_boost(delta,boosting,faced)
	
	# Apply gravity
	body.velocity += body.get_gravity() * delta
	
	# Move
	body.velocity.x += direction * speed * 2 * float(body.submerge) * delta
	body.velocity.y -= float(body.submerge) * body.get_gravity().y * pow(abs(body.Floater_3.global_position.y/10),1) * delta
	
	# Rotate
	body.rotate(-direction * rotate_factor * delta)
	
	# Amortiguate velocity
	body.velocity.x += -sign(body.velocity.x) * abs(body.velocity.x) * linear_damp.x
	body.velocity.y += -sign(body.velocity.y) * abs(body.velocity.y) * linear_damp.y
	body.velocity.x = sign(body.velocity.x) * clamp(abs(body.velocity.x), 0, 50000)
	body.velocity.y = sign(body.velocity.y) * clamp(abs(body.velocity.y), 0, 50000)
	
	# Amortiguate rotation
	body.rotation = move_toward(body.rotation, 0, float(body.submerge) * angular_damp * (abs(body.rotation*5)) * delta)
	
	# MOVE FUNCTION
	body.move_and_slide()

# Boost
func apply_boost(delta,boosting:bool,faced:float) -> void:
	print("D")
	body.velocity.x += cos(body.rotation) * float(boosting) * faced * 5000
	body.velocity.y += sin(body.rotation) * float(boosting) * faced * 5000
	print(Vector2(cos(body.rotation),sin(body.rotation)))
	print(body.velocity.normalized())
# Collision
func wall_collision(force: Vector2) -> void:
	pass

func ennemy_collision(force: Vector2) -> void:
	pass
