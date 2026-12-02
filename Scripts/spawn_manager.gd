extends Node2D

func spawn_protocol(amount) -> void:
	var spawn_array := []
	
	for i in get_children():
		spawn_array.insert(0,i)
	spawn_array.shuffle()
	
	for i in amount:
		if i > spawn_array.size() - 1:
			return
		spawn_array[i].spawn()
