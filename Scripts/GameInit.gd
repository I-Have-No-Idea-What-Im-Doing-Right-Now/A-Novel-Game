extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Singleton initializes LevelInfo to null before
	# any other _ready runs. _ready of bookshelves will
	# take their spot in the array
	LevelInfo.init_level(LevelInfo.levelWidth, LevelInfo.levelHeight)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
