extends Node
class_name BookshelfPath

var gridPos: Vector2i

func _init(position: Vector2i) -> void:
	assert(LevelInfo.cell_is_in_bounds(position.x, position.y))
	gridPos = position
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
	
func delete() -> void:
	# Only clear from the level array if something has not taken its place
	if LevelInfo.get_level_cell(gridPos.x, gridPos.y) is BookshelfPath:
		LevelInfo.clear_level_cell(gridPos.x, gridPos.y)
