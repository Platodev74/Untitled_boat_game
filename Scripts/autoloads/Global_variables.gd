class_name GlobalVariables extends Node

var time_scale: float
const streams := {
"boost":preload("res://Audio/boost.wav"),
"boost2":preload("res://Audio/boost2.wav"),
"wall_hit":preload("res://Audio/wall_hit.wav")}

var world:= preload("res://Scenes/world.tscn")

func scene_changer(target:PackedScene) -> void:
	get_tree().current_scene.call_deferred("queue_free")
	get_tree().call_deferred("unload_current_scene")
	get_tree().change_scene_to_packed(target)
