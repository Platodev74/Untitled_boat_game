class_name AudioComponent 
extends Node

const AUDIO = preload("uid://cikmeon46fpte")

func play_sound(sound: AudioStreamWAV) -> void:
	var audio_player := AUDIO.instantiate()
	audio_player.volume_db = -5.0
	audio_player.pitch_scale = randf_range(0.125,1.5)
	add_child(audio_player)
	audio_player.setter(sound)
	audio_player.play()
