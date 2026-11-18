extends Node2D

@export var levelBounds: LevelBounds
@export var levelSize: Vector2i = Vector2i(19, 10)

func _enter_tree() -> void:
	# _enter_tree initializes LevelInfo to null before
	# any _ready runs. _ready of bookshelves will
	# take their spot in the array.
	
	LevelInfo.init_level(levelSize.x, levelSize.y)
	levelBounds.init_level_bounds(levelSize.x, levelSize.y)
