extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(Global.enemies["simple"]["speed"])
	Global.level = 0
	Global.spawn_allowed = true
	Global.slowed_time = 0
	Global.slow_possible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.time_scale < 1:
		Global.slowed_time += delta
	else:
		Global.slowed_time = clamp(Global.slowed_time - delta*0.25,0,2) 
