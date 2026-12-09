extends CanvasLayer

@onready var level_ui: Control = %Level_UI
@onready var boost_bar: TextureProgressBar = %boost_bar

@onready var boss_ui: Control = %Boss_UI
@onready var boat: CharacterBody2D = %Boat

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	level_ui.visible = true
	boss_ui.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	boost_bar.value = boat.can_boost_progress * 300
