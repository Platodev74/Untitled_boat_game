extends CharacterBody2D

@onready var Floater_1: Area2D = %Floater_1
@onready var Floater_2: Area2D = %Floater_2
@onready var Floater_3: Area2D = %Floater_3


var linear_damp := Vector2(750,150)

var speed := 1000.0
var buoyancy_force := 3000

var submerge:bool
var floater_1: bool
var floater_2: bool
var floater_3: bool


func _physics_process(delta: float) -> void:
	velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x += direction * speed * 2 * delta
	velocity.y -= float(floater_3) * get_gravity().y * pow(abs(Floater_3.global_position.y/10),1) * delta
	
	velocity.x = move_toward(velocity.x, 0, linear_damp.x * delta)
	velocity.y = move_toward(velocity.y, 0, linear_damp.y * delta)
	velocity.x = sign(velocity.x) * clamp(abs(velocity.x), 0, 500)
	move_and_slide()
	print(Floater_3.global_position.y/60)

func _on_boat_area_area_entered(area: Area2D) -> void:
	print("DGSV")
	if area.is_in_group("water"):
		submerge = true

func _on_floater_1_area_entered(area: Area2D) -> void:
	if area.is_in_group("water"):
		floater_1 = true

func _on_floater_2_area_entered(area: Area2D) -> void:
	if area.is_in_group("water"):
		floater_2 = true

func _on_floater_3_area_entered(area: Area2D) -> void:
	if area.is_in_group("water"):
		floater_3 = true

func _on_boat_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("water"):
		submerge = false

func _on_floater_1_area_exited(area: Area2D) -> void:
	if area.is_in_group("water"):
		floater_1 = false

func _on_floater_2_area_exited(area: Area2D) -> void:
	if area.is_in_group("water"):
		floater_2 = false

func _on_floater_3_area_exited(area: Area2D) -> void:
	if area.is_in_group("water"):
		floater_3 = false
