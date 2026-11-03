extends Node2D

func shift_all(direction: Vector2) -> void:
	# If we loop over LevelInfo.level, we will encounter the
	# same block twice if it moves to a farther position in the array.
	# Copy the array to avoid this
	
	var levelCopy = LevelInfo.level.duplicate()
	
	if direction == Vector2.UP:
		# Evaluate through the list (top to bottom)
		for cell in levelCopy:
			if cell is BookshelfTile:
				cell.shift(direction)
	if direction == Vector2.DOWN:
		# Evaluate backwards (bottom to top)
		for i in range(levelCopy.size() - 1, -1, -1):
			var cell = levelCopy[i]
			if cell is BookshelfTile:
				cell.shift(direction)
	if direction == Vector2.LEFT:
		# Evaluate in columns starting from left (left to right)
		for i in range(0, LevelInfo.levelWidth):
			for j in range(0, LevelInfo.levelHeight):
				var cell = levelCopy[i + (j * LevelInfo.levelWidth)]
				if cell is BookshelfTile:
					cell.shift(direction)
	if direction == Vector2.RIGHT:
		# Evaluate in columns starting from left
		for i in range(LevelInfo.levelWidth - 1, -1, -1):
			for j in range(0, LevelInfo.levelHeight):
				var cell = levelCopy[i + (j * LevelInfo.levelWidth)]
				if cell is BookshelfTile:
					cell.shift(direction)
	
	# TODO: IMPLEMENT 2048-STYLE SHIFTING
	# EVALUATE IN THE RIGHT ORDER 
	# Evaluate starting at side being pointed at

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ShiftUp"):
		shift_all(Vector2.UP)
	elif event.is_action_pressed("ShiftDown"):
		shift_all(Vector2.DOWN)
	elif event.is_action_pressed("ShiftLeft"):
		shift_all(Vector2.LEFT)
	elif event.is_action_pressed("ShiftRight"):
		shift_all(Vector2.RIGHT)
