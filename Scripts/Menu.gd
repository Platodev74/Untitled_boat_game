extends Node2D

@onready var audio_component: AudioComponent = $AudioComponent

@export var light:= PointLight2D
@export var particles:= CPUParticles2D
@onready var water_r: TileMapLayer = %TileMapLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	light.position = Vector2(500 + cos(Time.get_unix_time_from_system() * 0.25)*400,
	250 + sin(Time.get_unix_time_from_system() * 0.25)*125)
	#particles.position = light.position
	particles.emission_sphere_radius = 600
	
	water_r.position = Vector2(cos(Time.get_unix_time_from_system() * 0.5)*00,
	sin(Time.get_unix_time_from_system())*5)
	



func _on_start_pressed() -> void:
	Global.scene_changer(Global.world)


func _on_hewoo_pressed() -> void:
	audio_component.play_sound(Global.streams["miaw"])
