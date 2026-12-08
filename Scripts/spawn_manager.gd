extends Node2D

func spawn_protocol(level) -> void:
	var spawn_array := []
	
	for i in get_children():
		spawn_array.insert(0,i)
	spawn_array.shuffle()
	
	await get_tree().create_timer(1.0).timeout
	
	for i in clamp(level * 5,10,100):
		print(i)
		if i > spawn_array.size() - 1:
			return
		spawn_array[i].spawn()
