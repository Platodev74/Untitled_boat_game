class_name HealthComponent extends Node

@export var max_health: float 
var health: float 

# Called when the node enters the scene tree for the first time.
func set_health() -> void:
	health = max_health

func lose_health(value) -> void:
	health -= value
