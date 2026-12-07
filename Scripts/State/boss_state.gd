extends State
class_name boss_state

@onready var state_machine: StateMachine = %StateMachine
@onready var boss_ui: Control = %Boss_UI

signal change_state

func Enter() -> void:
	print("boss_enter")
	boss_ui.visible = true

func Update(_delta: float) -> void:
	await get_tree().create_timer(1.0).timeout
	change_state.emit(self,"game_loop")

func Exit() -> void:
	boss_ui.visible = false
	print("boss_exit")
