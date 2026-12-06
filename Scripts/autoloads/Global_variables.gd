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

var world:= preload("res://Scenes/world.tscn")

var time_scale:= 1.0

func scene_changer(target:PackedScene) -> void:
	get_tree().current_scene.call_deferred("queue_free")
	get_tree().call_deferred("unload_current_scene")
	get_tree().change_scene_to_packed(target)
