class_name GlobalVariables extends Node

const streams := {
"alarm":preload("res://Audio/alarm.wav"),
"boost":preload("res://Audio/boost.wav"),
"boost2":preload("res://Audio/boost2.wav"),
"coin":preload("res://Audio/coin.wav"),
"enemy_hit":preload("res://Audio/enemy_hit.wav"),
"miaw":preload("res://Audio/miaw.wav"),
"upgrade":preload("res://Audio/upgrade.wav"),
"wall_hit":preload("res://Audio/wall_hit.wav")}

const enemies := {
"simple": {"speed": 30000.0, "max_health": 3.0}
}

var world:= preload("res://Scenes/world.tscn")
var slowed_time: float:
	set(value):
		slowed_time = value
		if slowed_time >= 200:
			slowed_time = 0
			temporal_speed_up()
var slow_possible: bool
var level: float
var time_scale:= 1.0
var current_sounds:= 0.0
var score: float:
	set(value):
		var prev = score
		score = value
		Signals.score_juice.emit(value - score)

var current_enemy_count:= 0:
	set(value): 
		current_enemy_count = value
		if current_enemy_count == 0:
			spawn_allowed = true

var spawn_allowed: bool:
	set(value): 
		spawn_allowed = value

func scene_changer(target:PackedScene) -> void:
	get_tree().current_scene.call_deferred("queue_free")
	get_tree().call_deferred("unload_current_scene")
	get_tree().change_scene_to_packed(target)

func temporal_speed_up() -> void:
	slow_possible = false
	time_scale = 1.0
	await get_tree().create_timer(2.0).timeout
	slow_possible = true
