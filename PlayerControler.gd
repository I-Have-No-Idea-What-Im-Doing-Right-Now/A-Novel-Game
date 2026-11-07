extends Node2D
class_name player

@export var gridPos: Vector2i = Vector2i(0, 0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = LevelInfo.get_cell_world_position(gridPos.x, gridPos.y)
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)

func move(direction: Vector2):
	var newGridPos = gridPos + Vector2i(direction.normalized())
	if (not LevelInfo.cell_is_in_bounds(newGridPos.x, newGridPos.y)): return
	if (LevelInfo.get_level_cell(newGridPos.x, newGridPos.y) != null): return
	
	LevelInfo.clear_level_cell(gridPos.x, gridPos.y)
	gridPos = newGridPos
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
	position = LevelInfo.get_cell_world_position(gridPos.x, gridPos.y)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("MoveUp"):
		move(Vector2.UP)
	elif event.is_action_pressed("MoveDown"):
		move(Vector2.DOWN)
	elif event.is_action_pressed("MoveLeft"):
		move(Vector2.LEFT)
	elif event.is_action_pressed("MoveRight"):
		move(Vector2.RIGHT)
