class_name AudioComponent 
extends Node

@export var audio_settings: Array[AudioStreamRandomizer]
const AUDIO = preload("uid://cikmeon46fpte")

func play_sound(sound: AudioStreamWAV) -> void:
	var audio_player := AUDIO.instantiate()
	add_child(audio_player)
	audio_player.setter(sound)
	audio_player.play()
	audio_player.finished.connect(audio_player.queue_free)
