class_name StateMachine
extends Node

@export var initial_state: State

var current_state: State
var states := {}

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.change_state.connect(Change_state)
	
	if initial_state:
		initial_state.Enter()
		current_state = initial_state

func _process(delta: float) -> void:
	pass

func Change_state(caller_state: State,target_state: String) -> void:
	if caller_state != current_state or current_state == states[target_state]:
		return
	
	var new_state_check = states.get(target_state.to_lower())
	if !new_state_check:
		return
	
	if current_state:
		current_state.Exit()
	
	new_state_check.Enter()
	current_state = new_state_check
	
