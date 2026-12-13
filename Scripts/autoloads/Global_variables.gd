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

var level: float
var time_scale:= 1.0
var current_sounds:= 0.0
var score: float:
	set(value):
		var prev = score
		score = value
		Signals.score_juice.emit(value - score)

var current_enemy_count: int:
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
