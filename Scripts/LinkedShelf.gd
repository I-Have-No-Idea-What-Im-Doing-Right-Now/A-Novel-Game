@tool
extends BookshelfTile
class_name LinkedShelf

@export var offsets: Array[Vector2i] = []
@export_tool_button("Rotate 90º") var rotateCallable: Callable = func():
	for i in range(offsets.size()):
		offsets[i] = Vector2i(-offsets[i].y, offsets[i].x) 
	rotate(PI / 2)
	var siblingOffset: Vector2
	var normalizedAngle: int = round(fposmod(rotation_degrees, 360.0))
	rotation_degrees = normalizedAngle
	if normalizedAngle == 0: siblingOffset = Vector2(0, 0)
	if normalizedAngle == 90: siblingOffset = Vector2(0, -1)
	if normalizedAngle == 180: siblingOffset = Vector2(-1, -1)
	if normalizedAngle == 270: siblingOffset = Vector2(-1, 0)
	for child in get_children():
		if child is Node2D:
			child.position = siblingOffset * LevelInfo.TILE_SIZE

func _ready() -> void:
	if Engine.is_editor_hint(): return
	super()
	
	# Register cells in level for all offsets
	for offset in offsets:
		LevelInfo.set_level_cell(self, gridPos.x + offset.x, gridPos.y + offset.y)
	
	# Make sure offsets includes (0, 0)
	if not offsets.has(Vector2i(0, 0)):
		offsets.push_back(Vector2i(0, 0))

func _process(delta: float) -> void:
	if Engine.is_editor_hint(): return
	super(delta)

func shift(direction: Vector2) -> void:
	var pathsToAdd: Array[BookshelfPath] = []
	var normalizedDirection: Vector2i = direction.normalized()
	
	# Clear the contents of the current cells
	for offset in offsets:
		LevelInfo.clear_level_cell(gridPos.x + offset.x, gridPos.y + offset.y)
	while true:
		var shouldExit = false
		
		for offset in offsets:
			# Calculate next position in grid and return if that space is out of bounds
			var nextGridPos = gridPos + normalizedDirection + offset
			if not (LevelInfo.cell_is_in_bounds(nextGridPos.x, nextGridPos.y)): 
				shouldExit = true
				break
			
			# Find the contents of cell being moved to
			var nextCell = LevelInfo.get_level_cell(nextGridPos.x, nextGridPos.y)
			# Return if cell is full with something other than a path from another shelf
			if (nextCell != null) and not (nextCell is BookshelfPath) and (nextCell != self): 
				shouldExit = true
				break
			
			# Create a bookshelf path, which adds itself to the level array
			# and will be deleted when animations finish
			pathsToAdd.push_back(BookshelfPath.new(gridPos + offset))
		if shouldExit: break
		gridPos += normalizedDirection
	
	# Set the new cells
	for offset in offsets:
		LevelInfo.set_level_cell(self, gridPos.x + offset.x, gridPos.y + offset.y)
	if (start_animation(LevelInfo.get_cell_world_position(gridPos.x, gridPos.y))):
		# clear paths and add new ones if a new animation was started by movement
		clearpaths()
		paths.append_array(pathsToAdd)
