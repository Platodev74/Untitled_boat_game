extends CanvasLayer

@onready var level_ui: Control = %Level_UI
@onready var boost_bar: TextureProgressBar = %boost_bar
@onready var boost_charge: TextureProgressBar = %boost_charge
@onready var score: Label = $Level_UI/MarginContainer/score
@onready var boss_ui: Control = %Boss_UI
@onready var boat: CharacterBody2D = %Boat
@onready var score_text = score.text
@onready var life: Label = %life

@export var curve: Curve

var juice:= false
var juice_meter:= 0.0
var sample:= 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signals.score_juice.connect(score_juice)
	level_ui.visible = true
	boss_ui.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	boost_bar.value = boat.movement_component.can_boost * 33.333
	boost_charge.value = boat.can_boost_progress * 500
	
	if juice == true:
		sample = move_toward(sample, 1.0,5 * delta)
	else:
		sample = 0
	
	if sample >= 1.0:
		juice = false
	
	score.set("theme_override_font_sizes/font_size", (curve.sample(sample) + 1) * 75)
	score.text = str(int(Global.score))
	
	life.text = str(int(boat.health_component.health))

func score_juice(increment) -> void:
	juice_meter += 1
	juice = true
