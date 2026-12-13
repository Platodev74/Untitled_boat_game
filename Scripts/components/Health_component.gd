class_name HealthComponent
extends Node

var max_health: float
var health: float 

func set_health() -> void:
	health = max_health

func lose_health(value) -> void:
	health -= value

func gain_health(value) -> void:
	health = clamp(health + value, 0, max_health)
