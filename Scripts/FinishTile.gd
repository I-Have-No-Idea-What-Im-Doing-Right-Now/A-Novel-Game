@tool
extends Node2D
class_name FinishTile

@export var gridPos = Vector2i(0, 0):
	set(value):
		gridPos = value
		position = LevelInfo.get_cell_world_position(value.x, value.y)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Engine.is_editor_hint(): return
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
