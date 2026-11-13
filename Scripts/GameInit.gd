extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Singleton initializes LevelInfo to null before
	# any other _ready runs. _ready of bookshelves will
	# take their spot in the array. In non-level scenes,
	# nothing will happen
	LevelInfo.init_level(LevelInfo.levelWidth, LevelInfo.levelHeight)
	
	# Load player's save data
	PlayerSave.load()
	
	# Connect a handler to the tree exiting signal
	get_window().close_requested.connect(_handle_game_close)

func _handle_game_close() -> void:
	# Save player's data
	PlayerSave.save()
	
	# Exit game
	get_tree().quit()
