class_name AudioComponent 
extends Node

@export var audio_settings: Array[AudioStreamRandomizer]
const AUDIO = preload("uid://cikmeon46fpte")

func play_sound(sound: String) -> void:
	var audio_player = AUDIO.instantiate()
	add_child(audio_player)
	audio_player.setter(audio_settings[Audio.Sound[sound]])
	audio_player.play()
	audio_player.finished.connect(audio_player.queue_free)
