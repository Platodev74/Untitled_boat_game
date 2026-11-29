extends CharacterBody2D


@onready var input_component: InputComponent = $InputComponent
@onready var movement_component: MovementComponent = $MovementComponent
@onready var target_component: TargetComponent = $TargetComponent
@onready var direction_component: DirectionComponent = $DirectionComponent
@onready var animation_component: AnimationComponent = $AnimationComponent

@onready var Floater_1: Area2D = %Floater_1
@onready var Floater_2: Area2D = %Floater_2
@onready var Floater_3: Area2D = %Floater_3
@onready var timer: Timer = %Timer

var submerge:bool
var floater_1: bool
var floater_2: bool
var floater_3: bool

func _process(delta: float) -> void:
	animation_component.animate_sprite(submerge,input_component.move_dir)

func _physics_process(delta: float) -> void:
	input_component.update()
	movement_component.update(delta,input_component.boost_just_pressed, input_component.boost_pressed,input_component.boost_released,input_component.move_dir,input_component.last_dir)
	target_component.move_camera(input_component.last_dir,delta)

func _on_boat_area_area_entered(area: Area2D) -> void:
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
