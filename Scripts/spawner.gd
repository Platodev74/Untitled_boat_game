extends Node2D

const enemy_scene = preload("res://Scenes/enemy.tscn")

func spawn() -> void:
	var enemy = enemy_scene.instantiate()
	add_child(enemy)
