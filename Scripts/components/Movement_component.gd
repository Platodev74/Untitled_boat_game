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
var can_boost:= 3.0
var is_boosting:= false
var recalc:= 0
var custom_delta:= 0.0
var second_custom_delta:= 0.0

func _ready() -> void:
	Signals.connect("recalculate_player_speed", recalculate_speed)

func update(delta: float,boost_just_pressed:bool,_boost_pressed:bool,boost_released:bool,direction:float,faced:float) -> void:
	custom_delta += delta * Global.time_scale
	second_custom_delta += delta * Global.time_scale
	
	if body == null or input_cmoponent == null:
		print("not BODY or INPUT_COMPONENT")
		return
	
	if body.floater_3:
		linear_damp = Vector2(0.05,0.05)
	else :
		linear_damp = Vector2(0.005,0.005)
	
	if body.submerge == true:
		can_boost = 3
	
	if boost_just_pressed and can_boost > 0:
		Signals.recalculate_player_speed.emit(false)
	
	if boost_released:
		apply_boost(delta,faced)
	
	# Apply gravity
	body.velocity += body.get_gravity() * delta * Global.time_scale * Global.time_scale
	
	# Move
	body.velocity.x += direction * speed * 2 * float(body.floater_3) * delta * Global.time_scale
	body.velocity.y -= float(body.floater_3) * body.get_gravity().y * pow(abs(body.Floater_3.global_position.y/10),1) * delta * Global.time_scale
	
	# Rotate
	body.rotate(-direction * rotate_factor * delta * (1 - float(body.floater_3) / 2))
	
	# Amortiguate velocity
	body.velocity.x += -sign(body.velocity.x) * abs(body.velocity.x) * linear_damp.x * Global.time_scale
	body.velocity.y += (-sign(body.velocity.y) * abs(body.velocity.y) * linear_damp.y * 1.5 + 2 * float(body.floater_3) / Global.time_scale) * Global.time_scale
	body.velocity.x = sign(body.velocity.x) * clamp(abs(body.velocity.x), 0, 50000 * Global.time_scale)
	body.velocity.y = sign(body.velocity.y) * clamp(abs(body.velocity.y), 0, 50000 * Global.time_scale)
	
	# Amortiguate rotation
	body.rotation = move_toward(body.rotation, 0, float(body.floater_3) * angular_damp * (abs(body.rotation*5)) * Global.time_scale * delta)
	
	if boost_just_pressed:
		body.velocity *= Global.time_scale
	
	# MOVE FUNCTION
	body.velocity *= float(Global.slow_possible)
	body.move_and_slide()

# Boost
func apply_boost(_delta,faced:float) -> void:
	if can_boost > 0 and is_boosting == false:
		body.velocity = 1.5*Vector2(cos(body.rotation) * faced * 2000,sin(body.rotation) * faced * 2000) * Global.time_scale
		await get_tree().process_frame
		is_boosting = true
		can_boost -= 1
		second_custom_delta = 0    
		second_timer(0.2)
		Signals.recalculate_player_speed.emit(true)

func recalculate_speed(value) -> void:
	recalc += 1
	if recalc:
		custom_delta = 0
		timer(0.2)
	else:
		pass
# Collision
func wall_collision(force: Vector2) -> void:
	body.velocity = force.normalized() * clamp(force.length(), 200, 2000) #* clamp(body.velocity.length()*0.5, 0, 10)
	Signals.recalculate_player_speed.emit(true)
	body.animation_component.collision_particles()

func enemy_collision(force: Vector2) -> void:
	body.velocity = force.normalized() * 3000 * Global.time_scale
	Signals.recalculate_player_speed.emit(true)
	body.animation_component.collision_particles()

func timer(value) -> void:
	if custom_delta >= value:
		if recalc > 1:
			recalc = 0
			return
		body.velocity *= 0.1
		recalc = 0
	else:
		await get_tree().create_timer(0.01).timeout
		timer(value)

func second_timer(value) -> void:
	if second_custom_delta >= value:
		is_boosting = false
	else:
		await get_tree().create_timer(0.01).timeout
		second_timer(value)
