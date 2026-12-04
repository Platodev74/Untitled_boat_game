extends State
class_name game_loop

@onready var spawner_manager: Node2D = %Spawner_manager

signal change_state

func spawn_protocol(level) -> void:
	spawner_manager.spawn_protocol(level)

func Enter() -> void:
	Signals.connect("spawn_protocol",spawn_protocol)

func Update(_delta: float) -> void:
	pass

func Exit() -> void:
	Signals.disconnect("spawn_protocol",spawn_protocol)
