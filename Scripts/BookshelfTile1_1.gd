extends BookshelfTile
class_name BookshelfTile1_1

func _process(delta: float) -> void:
	process_animation(delta)

func shift(direction: Vector2) -> void:
	var pathsToAdd: Array[BookshelfPath] = []
	var normalizedDirection: Vector2i = direction.normalized()
	
	# Clear the contents of the current cell
	LevelInfo.clear_level_cell(gridPos.x, gridPos.y)
	while true:
		# Calculate next position in grid and return if that space is out of bounds
		var nextGridPos = gridPos + normalizedDirection
		if not (LevelInfo.cell_is_in_bounds(nextGridPos.x, nextGridPos.y)): break
		
		# Find the contents of cell being moved to
		var nextCell = LevelInfo.get_level_cell(nextGridPos.x, nextGridPos.y)
		# Return if cell is full with something other than a path from another shelf
		if (nextCell != null) and not (nextCell is BookshelfPath): break
		
		# Create a bookshelf path, which adds itself to the level array
		# and will be deleted when animations finish
		pathsToAdd.push_back(BookshelfPath.new(gridPos))
		
		gridPos = nextGridPos
	
	# Set the new cell
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
	if (start_animation(LevelInfo.get_cell_world_position(gridPos.x, gridPos.y))):
		# clear paths and add new ones if a new animation was started by movement
		clearpaths()
		paths.append_array(pathsToAdd)
