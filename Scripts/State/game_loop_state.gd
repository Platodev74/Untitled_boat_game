extends State
class_name game_loop

@onready var state_machine: StateMachine = %StateMachine
@onready var spawner_manager: Node2D = %Spawner_manager

signal change_state

func spawn_protocol(level) -> void:
	spawner_manager.spawn_protocol(level)

func Enter() -> void:
	print("game_loop_enter")
	Signals.connect("spawn_protocol",spawn_protocol)

func Update(_delta: float) -> void:
	if Global.spawn_allowed:
		Global.level += 1
		Global.spawn_allowed = false
		if (int(Global.level) % 10) == 0 and int(Global.level) != 1:
			change_state.emit(self,"boss_state")
			return
		await get_tree().create_timer(1.0).timeout
		spawn_protocol(Global.level)

func Exit() -> void:
	print("game_loop_exit")
	Signals.disconnect("spawn_protocol",spawn_protocol)
