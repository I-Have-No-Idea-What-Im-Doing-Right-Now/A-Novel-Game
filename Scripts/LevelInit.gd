extends Node2D

@export var levelBounds: LevelBounds
@export var levelSize: Vector2i = Vector2i(19, 10)

func _enter_tree() -> void:
	# _enter_tree initializes LevelInfo to null before
	# any _ready runs. _ready of bookshelves will
	# take their spot in the array.
	
	LevelInfo.init_level(levelSize.x, levelSize.y)
	levelBounds.init_level_bounds(levelSize.x, levelSize.y)
	
	for x in range(levelSize.x):
		for y in range(levelSize.y):
			var tile = Sprite2D.new()
			tile.centered = false
			tile.position = LevelInfo.get_cell_world_position(x, y)
			tile.scale = Vector2(6.25, 6.25)
			
			tile.texture = load("res://Sprites/Level Visuals/Floor Tile Variant " + str(randi_range(0, 5)) + ".png")
			levelBounds.add_child(tile)
