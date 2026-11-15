extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Load player's save data
	PlayerSave.load()
	
	# Connect a handler to the tree exiting signal
	get_window().close_requested.connect(_handle_game_close)

func _handle_game_close() -> void:
	# Save player's data
	PlayerSave.save()
	
	# Exit game
	get_tree().quit()
