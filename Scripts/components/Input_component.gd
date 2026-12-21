class_name InputComponent extends Node

@export var body: CharacterBody2D

var move_dir:= 0.0
var boost_pressed: bool
var boost_just_pressed: bool
var boost_released: bool
var started_shooting: bool
var shooting: bool
var last_dir:= 1.0
var right:= true
var left:= false

func update() -> void:
	move_dir = Input.get_axis("left","right")
	boost_pressed = Input.is_action_pressed("boost")
	boost_just_pressed = Input.is_action_just_pressed("boost")
	boost_released = Input.is_action_just_released("boost")
	right = Input.is_action_just_pressed("right")
	left = Input.is_action_just_pressed("left")
	
	if boost_pressed and Global.slow_possible:
		Global.time_scale = 0.25
	if boost_released and Global.slow_possible:
		Global.time_scale = 1.0
	
	if move_dir != 0 and body.submerge:
		last_dir = move_dir
