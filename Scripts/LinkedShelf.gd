@tool
extends BookshelfTile
class_name LinkedShelf

@export var shelfRotation: int = 0

@export var offsets: Array[Vector2i] = []
@export_range(0, 360, 90, "prefer_slider") var rotationLimit: int = 360
@export var spriteName: String = ""
@export var customSpriteOffsets: Array[Vector2] = [Vector2(0, 0), Vector2(0, -1), Vector2(-1, -1), Vector2(-1, 0)]
@export_tool_button("Rotate 90º", "RotateRight") var rotateCallable: Callable = func():
	
	var siblingOffset: Vector2
	var oldAngle = shelfRotation
	shelfRotation += 90
	var normalizedAngle: int = posmod(shelfRotation, rotationLimit)
	shelfRotation = normalizedAngle
	var ammountRotated: int = posmod(shelfRotation - oldAngle, 360) # Calculate the effective ammount rotated in case modulo messes things up
	
	@warning_ignore("integer_division")
	for n in range(ammountRotated / 90):
		for i in range(offsets.size()):
			offsets[i] = Vector2i(-offsets[i].y, offsets[i].x)
	print("Rotated to %dº" % shelfRotation)
	
	if normalizedAngle == 0: siblingOffset = customSpriteOffsets[0]
	if normalizedAngle == 90: siblingOffset = customSpriteOffsets[1]
	if normalizedAngle == 180: siblingOffset = customSpriteOffsets[2]
	if normalizedAngle == 270: siblingOffset = customSpriteOffsets[3]
	for child in get_children():
		if child is Sprite2D:
			child.position = siblingOffset * LevelInfo.TILE_SIZE
			assert(load("res://Sprites/Level Tiles/Linked Shelves/%s%d.png" % [spriteName, normalizedAngle]), "Could not find sprite %s%d" % [spriteName, normalizedAngle])
			child.texture = load("res://Sprites/Level Tiles/Linked Shelves/%s%d.png" % [spriteName, normalizedAngle])

func _ready() -> void:
	super()
	if Engine.is_editor_hint(): return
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
