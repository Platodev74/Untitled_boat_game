extends Camera2D

@export var target := Node2D
@export var boat := CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	zoom.x = lerp(zoom.x,clamp(abs(1/(boat.velocity.length()/(10000 * pow(Global.time_scale,1.5)/global_position.y))),0.75,1.5),1.5*delta)
	zoom.y = zoom.x
