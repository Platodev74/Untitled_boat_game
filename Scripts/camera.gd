extends Camera2D

@onready var target = $".."
@onready var boat = $"../.."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	zoom.x = lerp(zoom.x,clamp(abs(1/(boat.linear_velocity.length()/600)),0.025,1.0),delta)
	zoom.y = zoom.x
