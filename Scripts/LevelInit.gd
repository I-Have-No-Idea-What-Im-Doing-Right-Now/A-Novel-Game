extends Node2D

@export var levelEnv: LevelEnvironement
@export var levelSize: Vector2i = Vector2i(19, 10)

func _enter_tree() -> void:
	# _enter_tree initializes LevelInfo to null before
	# any _ready runs. _ready of bookshelves will
	# take their spot in the array.
	
	LevelInfo.init_level(levelSize.x, levelSize.y)
	levelEnv.init_level_env(levelSize.x, levelSize.y)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
