extends Node2D
class_name BookshelfTile

const ANIMLENGTH: float = 0.1

@export var gridPos = Vector2i(0, 0)
var targetPos: Vector2 = Vector2(0, 0)
var animStartPos: Vector2 = Vector2(0, 0)
var _animProgress: float = -1
var _paths: Array[BookshelfPath] = []

func clear_paths() -> void:
	if _paths.is_empty(): return
	for i in range(_paths.size()):
		_paths[i].delete()
	_paths.clear()

func start_animation(nextPosition: Vector2) -> bool:
	if nextPosition == targetPos:
		return false
	position = targetPos # Teleport to the end position of last animation if needed
	animStartPos = position # Make the animation interpolate from the current position
	targetPos = nextPosition # Make the target position for the animation the passed value
	_animProgress = 0
	return true

func step_animation_progress(delta: float) -> void:
	_animProgress += delta / ANIMLENGTH
	_animProgress = clampf(_animProgress, 0, 1)

func process_animation(delta: float) -> void:
	if _animProgress == 1:
		clear_paths()
		_animProgress = -1
		return
	if _animProgress == -1: return
	step_animation_progress(delta)
	position = animStartPos.lerp(targetPos, _animProgress**2 * (6*_animProgress**3 - 15*_animProgress**2 + 10*_animProgress))

func _ready() -> void:
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
	position = LevelInfo.get_cell_world_position(gridPos.x, gridPos.y)
	targetPos = position
	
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
		clear_paths()
		_paths.append_array(pathsToAdd)
