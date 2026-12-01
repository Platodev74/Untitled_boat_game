class_name AudioSettings
extends Node

var Sound = {
	"alarm":0,
	"boost":1,
	"coin":2,
	"enemy_hit":3,
	"upgrade":4,
	"wall_hit":5
}

@export var sound: String
@export var stream: AudioStreamRandomizer
