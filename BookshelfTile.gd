extends Node2D
class_name BookshelfTile

@export var gridPos = Vector2i(0, 0)

func _ready() -> void:
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
	position = LevelInfo.get_cell_world_position(gridPos.x, gridPos.y)

func shift(direction: Vector2) -> void:
	var normalizedDirection: Vector2i = direction.normalized()
	var shiftVector: Vector2 = normalizedDirection * LevelInfo.TILE_SIZE
	
	while true:
		# Calculate next position in grid and return if that space is out of bounds
		var nextGridPos = gridPos + normalizedDirection
		if not (LevelInfo.cell_is_in_bounds(nextGridPos.x, nextGridPos.y)): return
		
		# Find the contents of cell being moved to. Return if it is full
		var nextCell = LevelInfo.get_level_cell(nextGridPos.x, nextGridPos.y)
		if nextCell != null: return
		
		# Clear the contents of the current cell and change grid position
		LevelInfo.clear_level_cell(gridPos.x, gridPos.y)
		gridPos += normalizedDirection
		
		# Set the new cell
		LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
		position += shiftVector
