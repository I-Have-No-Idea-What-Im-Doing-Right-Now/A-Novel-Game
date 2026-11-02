extends Node2D
class_name BookshelfTile

var gridPos = Vector2(0, 0)

func shift(direction: Vector2) -> void:
	var normalizedDirection = direction.normalized()
	var shiftVector: Vector2 = normalizedDirection * LevelInfo.TILE_SIZE
	LevelInfo.set_level_cell(LevelInfo.TileContents.EMPTY, gridPos.x, gridPos.y)
	gridPos += normalizedDirection
	print(gridPos)
	LevelInfo.set_level_cell(LevelInfo.TileContents.BOOKSHELF, gridPos.x, gridPos.y)
	position += shiftVector

	# TODO: IMPLEMENT 2048-STYLE SHIFTING
	# HOW? PRIORITY FOR A SPOT BASED ON DISTANCE TRAVELED
