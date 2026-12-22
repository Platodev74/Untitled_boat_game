extends Node2D

@export var spawn_curve: Curve

func spawn_protocol(level) -> void:
	var spawn_array := []
	
	for i in get_children():
		spawn_array.insert(0,i)
	spawn_array.shuffle()
	
	for i in clamp(spawn_curve.sample(level),3*level,99):
		if i > spawn_array.size() - 1:
			return
		spawn_array[i].spawn()
