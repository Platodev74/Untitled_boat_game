extends Node

signal spawn_protocol
signal recalculate_player_speed
signal score_juice

func _ready() -> void:
	await get_tree().create_timer(4.0).timeout
	#spawn_protocol.emit(20.0)
