extends Node2D

const shiftSfx: AudioStream = preload("res://Sounds/SFX/Shift.wav")

func shift_all(direction: Vector2) -> void:
	# Play shift sound effect
	var player := AudioStreamPlayer.new()
	player.stream = shiftSfx
	player.volume_db = -15
	player.pitch_scale = randf_range(0.8, 1.2) # Randomize pitch a little
	player.finished.connect(player.queue_free)
	add_child(player)
	player.play()
	
	# If we loop over LevelInfo.level, we will encounter the
	# same block twice if it moves to a farther position in the array.
	# Copy the array to avoid this
	var levelCopy = LevelInfo.level.duplicate()
	
	if direction == Vector2.UP:
		# Evaluate through the list (top to bottom)
		for cell in levelCopy:
			if cell is BookshelfTile:
				cell.trigger_shift(direction)
	elif direction == Vector2.DOWN:
		# Evaluate backwards (bottom to top)
		for i in range(levelCopy.size() - 1, -1, -1):
			var cell = levelCopy[i]
			if cell is BookshelfTile:
				cell.trigger_shift(direction)
	elif direction == Vector2.LEFT:
		# Evaluate in columns starting from left (left to right)
		for i in range(0, LevelInfo.levelWidth):
			for j in range(0, LevelInfo.levelHeight):
				var cell = levelCopy[i + (j * LevelInfo.levelWidth)]
				if cell is BookshelfTile:
					cell.trigger_shift(direction)
	elif direction == Vector2.RIGHT:
		# Evaluate in columns starting from left
		for i in range(LevelInfo.levelWidth - 1, -1, -1):
			for j in range(0, LevelInfo.levelHeight):
				var cell = levelCopy[i + (j * LevelInfo.levelWidth)]
				if cell is BookshelfTile:
					cell.trigger_shift(direction)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ShiftUp"):
		shift_all(Vector2.UP)
	elif event.is_action_pressed("ShiftDown"):
		shift_all(Vector2.DOWN)
	elif event.is_action_pressed("ShiftLeft"):
		shift_all(Vector2.LEFT)
	elif event.is_action_pressed("ShiftRight"):
		shift_all(Vector2.RIGHT)
