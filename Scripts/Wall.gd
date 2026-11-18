@tool
extends Node2D
class_name Wall

@export var gridPos: Vector2i:
	set(value):
		gridPos = value
		position = LevelInfo.get_cell_world_position(gridPos.x, gridPos.y)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Engine.is_editor_hint(): return
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
