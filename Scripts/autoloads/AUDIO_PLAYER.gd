extends AudioStreamPlayer

var initial_pitch: float
var initial_volume: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.current_sounds += 1.0
	initial_pitch = pitch_scale
	initial_volume = volume_db

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	volume_db = clamp(initial_volume * Global.current_sounds / 5,-30,-5)
	pitch_scale = clamp(initial_pitch * Global.time_scale,0.75,2)

func setter(_stream) -> void:
	stream = _stream

func _exit_tree() -> void:
	Global.current_sounds -= 1

func _on_finished() -> void:
	call_deferred("queue_free")
