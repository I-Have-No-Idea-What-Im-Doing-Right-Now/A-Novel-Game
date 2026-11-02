extends Node
class_name LevelInfo

enum TileContents {
	EMPTY = 0,
	PLAYER = 1,
	BOOKSHELF = 2,
	LEVEL_EDGE = 3,
	
}

const TILE_SIZE: int = 100

static var levelWidth: int = 5
static var levelHeight: int = 5
static var level: Array[TileContents]

static func get_level_cell(x: int, y: int) -> int:
	assert(x <= levelWidth, "Out of bounds x coordinate passed to get_level_cell")
	assert(y <= levelHeight, "Out of bound y coordinate passed to get_level_cell")
	# Return the element x items in to row y
	return level[x + (levelWidth * y)]

static func set_level_cell(value: TileContents, x: int, y: int) -> TileContents:
	assert(x < levelWidth, "Out of bounds x coordinate passed to set_level_cell")
	assert(y < levelHeight, "Out of bound y coordinate passed to set_level_cell")
	level[x + (levelWidth * y)] = value
	return value

static func get_cell_world_position(x: int, y: int) -> Vector2:
	var xWorldPos = x * TILE_SIZE
	var yWorldPos = y * TILE_SIZE
	return Vector2(xWorldPos, yWorldPos)

static func init_level(w: int, h: int):
	levelWidth = w
	levelHeight = h
	level = []
	level.resize(levelHeight * levelWidth)
	level.fill(TileContents.EMPTY)
