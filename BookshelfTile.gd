extends Node2D
class_name BookshelfTile

var gridPos = Vector2(0, 0)

func shift(direction: Vector2) -> void:
	var normalizedDirection = direction.normalized()
	var shiftVector: Vector2 = normalizedDirection * LevelInfo.TILE_SIZE
	
	while true:
		var nextGridPos = gridPos + normalizedDirection
		if not (LevelInfo.cell_is_in_bounds(nextGridPos.x, nextGridPos.y)): return
		
		var nextCell = LevelInfo.get_level_cell(nextGridPos.x, nextGridPos.y)
		if nextCell != LevelInfo.TileContents.EMPTY: return
		
		LevelInfo.set_level_cell(LevelInfo.TileContents.EMPTY, gridPos.x, gridPos.y)
		gridPos += normalizedDirection
		print(gridPos)
		LevelInfo.set_level_cell(LevelInfo.TileContents.BOOKSHELF, gridPos.x, gridPos.y)
		position += shiftVector
	
	# TODO: IMPLEMENT 2048-STYLE SHIFTING
	# HOW? PRIORITY FOR A SPOT BASED ON DISTANCE TRAVELED
	# OR BETTER!? JUST EVALUATE IN THE RIGHT ORDER
