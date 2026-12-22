extends CharacterBody2D

@export var vignette_curve: Curve

@onready var input_component: InputComponent = $InputComponent
@onready var movement_component: MovementComponent = $MovementComponent
@onready var target_component: TargetComponent = $TargetComponent
@onready var direction_component: DirectionComponent = $DirectionComponent
@onready var animation_component: AnimationComponent = $AnimationComponent
@onready var audio_component: AudioComponent = %AudioComponent
@onready var health_component: HealthComponent = $HealthComponent
@onready var shader_texture: ColorRect = %shader_texture
@onready var Floater_1: Area2D = %Floater_1
@onready var Floater_2: Area2D = %Floater_2
@onready var Floater_3: Area2D = %Floater_3
@onready var water_particles: CPUParticles2D = %Water_particles
@onready var collision_particles: CPUParticles2D = %Collision_particles
@onready var boost_particles: CPUParticles2D = %Boost_particles
@onready var sfx: AudioStreamPlayer = %Sfx
@onready var boost_particles_2: CPUParticles2D = %Boost_particles2


var submerge: bool
var floater_1: bool
var floater_2: bool
var floater_3: bool
var can_boost_progress:= 100.0
var hits: int

func _ready() -> void:
	health_component.max_health = 100
	health_component.set_health()

func _process(delta: float) -> void:
	animation_component.animate_sprite(submerge,input_component.move_dir)
	animation_component.particles(delta, movement_component.is_boosting)
	
	shader_texture.material.set_shader_parameter("vignette",
	move_toward(shader_texture.material.get_shader_parameter("vignette"),vignette_curve.sample(Global.time_scale),100 * delta))

func _physics_process(delta: float) -> void:
	can_boost_progress = movement_component.second_custom_delta
	input_component.update(delta)
	direction_component.read_direction()
	movement_component.update(delta,input_component.boost_just_pressed, input_component.boost_pressed,input_component.boost_released,input_component.move_dir,input_component.last_dir)
	target_component.move_camera(input_component.last_dir,delta)
	
	if input_component.boost_released and movement_component.can_boost > 0 and movement_component.is_boosting == false:
		audio_component.play_sound(Global.streams["boost"])

func enemy_collision(area) -> void:
	var area_pos = area.global_position
	if movement_component.is_boosting == true:
		health_component.gain_health(5)
		movement_component.can_boost += 1
		hits += 1
		if hits >= 4:
			hits = 0
			movement_component.can_boost += 1
		if area.get_parent().has_method("take_damage"):
			area.get_parent().take_damage(1)
		direction_component.enemy_collision(area_pos)
	else:
		health_component.lose_health(10)
		direction_component.enemy_collision(area_pos)

func _on_boat_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("water"):
		submerge = true
	if area.get_parent().is_in_group("enemy"):
		enemy_collision(area)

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

func _on_boat_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("walls"):
		direction_component.wall_collision()
		audio_component.play_sound(Global.streams["wall_hit"])
