extends Node2D

# You can use @export to make a value appear
# in the scene editor. This sets a minimum and
# maximum value that can be set in the editor
# and makes it into a slider

@export_range(10, 240, 1, "prefer_slider") var fps_target: int = 60:
	# Updates the fps_target when slider changes
	set(value): 
		fps_target = value
		Engine.max_fps = fps_target

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.max_fps = fps_target
