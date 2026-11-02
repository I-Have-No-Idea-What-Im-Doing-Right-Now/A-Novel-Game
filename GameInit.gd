extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	LevelInfo.init_level(5, 5)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
