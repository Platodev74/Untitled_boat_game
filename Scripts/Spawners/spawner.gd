extends Node2D

const enemy_scene = preload("uid://j05q61253ot3")

func spawn() -> void:
	print("SPAWN")
	var enemy = enemy_scene.instantiate()
	enemy.type = Global.enemies["simple"]
	add_child(enemy)
