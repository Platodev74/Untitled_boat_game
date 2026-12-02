class_name MovementComponent extends Node

@export var body: CharacterBody2D
@export var input_cmoponent: InputComponent
@export var direction_component: DirectionComponent

@export var speed := 1000.0
@export var boost_force := 0
@export var rotate_factor := 2.0
@export var buoyancy_force := 3000
var linear_damp : Vector2
var angular_damp := 1
var can_boost: bool = true


func update(delta: float,boost_just_pressed:bool,_boost_pressed:bool,boost_released:bool,direction:float,faced:float) -> void:
	if body == null or input_cmoponent == null:
		print("not BODY or INPUT_COMPONENT")
		return
	
	if body.floater_3:
		linear_damp = Vector2(0.05,0.05)
	else :
		linear_damp = Vector2(0.025,0.025)
	
	
	if boost_released:
		apply_boost(delta,faced)
	
	# Apply gravity
	body.velocity += body.get_gravity() * delta * Global.time_scale * Global.time_scale
	
	# Move
	body.velocity.x += direction * speed * 2 * float(body.floater_3) * delta * Global.time_scale
	body.velocity.y -= float(body.floater_3) * body.get_gravity().y * pow(abs(body.Floater_3.global_position.y/10),1) * delta * Global.time_scale
	
	# Rotate
	body.rotate(-direction * rotate_factor * delta)
	
	# Amortiguate velocity
	body.velocity.x += -sign(body.velocity.x) * abs(body.velocity.x) * linear_damp.x * Global.time_scale
	body.velocity.y += (-sign(body.velocity.y) * abs(body.velocity.y) * linear_damp.y + 2 * float(body.floater_3) / Global.time_scale) * Global.time_scale
	body.velocity.x = sign(body.velocity.x) * clamp(abs(body.velocity.x), 0, 50000 * Global.time_scale)
	body.velocity.y = sign(body.velocity.y) * clamp(abs(body.velocity.y), 0, 50000 * Global.time_scale)
	
	# Amortiguate rotation
	body.rotation = move_toward(body.rotation, 0, float(body.floater_3) * angular_damp * (abs(body.rotation*5)) * Global.time_scale * delta)
	
	if boost_just_pressed:
		body.velocity *= Global.time_scale
	
	# MOVE FUNCTION
	body.move_and_slide()

# Boost
func apply_boost(_delta,faced:float) -> void:
	if can_boost:
		body.velocity.x = cos(body.rotation) * faced * 8000
		body.velocity.y = sin(body.rotation) * faced * 8000
		await get_tree().process_frame
		can_boost = false
		await get_tree().create_timer(0.3).timeout
		body.velocity *= 0.1
		can_boost = true

# Collision
func wall_collision(force: Vector2) -> void:
	body.velocity = force.normalized() * clamp(force.length(), 200, 2000) #* clamp(body.velocity.length()*0.5, 0, 10)
	body.animation_component.collision_particles()

func enemy_collision(force: Vector2) -> void:
	body.velocity = force.normalized() * clamp(force.length(), 200, 2000) #* clamp(body.velocity.length()*0.5, 0, 10)
	body.animation_component.collision_particles()
