class_name StateMachine
extends Node

@export var initial_state: State

var current_state: State
var states := {}

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
	current_state = initial_state

func _process(delta: float) -> void:
	pass
