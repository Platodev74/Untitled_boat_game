extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pitch_scale = clamp(Global.time_scale,1,2)
	if Global.time_scale < 1:
		bus = "Music"
	else:
		bus = "Master"
