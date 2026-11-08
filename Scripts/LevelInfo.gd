extends Node
class_name LevelInfo

const TILE_SIZE: int = 100

static var levelWidth: int = 19
static var levelHeight: int = 10
static var level: Array

static func clear_level_cell(x: int, y: int) -> void:
	set_level_cell(null, x, y)

static func cell_is_in_bounds(x: int, y: int) -> bool:
	return (x < levelWidth) && (y < levelHeight) && (x >= 0) && (y >= 0)

static func get_level_cell(x: int, y: int):
	assert(cell_is_in_bounds(x, y), "Out of bounds x coordinate passed to get_level_cell")

	# Return the element x items in to row y
	return level[x + (levelWidth * y)]

static func set_level_cell(reference, x: int, y: int) -> void:
	assert(cell_is_in_bounds(x, y), "Out of bounds x coordinate passed to set_level_cell")
	
	level[x + (levelWidth * y)] = reference

static func get_cell_world_position(x: int, y: int) -> Vector2:
	var xWorldPos = x * TILE_SIZE
	var yWorldPos = y * TILE_SIZE
	return Vector2(xWorldPos, yWorldPos)

static func init_level(w: int, h: int) -> void:
	levelWidth = w
	levelHeight = h
	level = []
	level.resize(levelHeight * levelWidth)
	level.fill(null)
