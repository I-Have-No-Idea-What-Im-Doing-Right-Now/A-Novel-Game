extends Node2D

const BOOKSHELF = preload("res://Bookshelf1_1.tscn")

func shift_all(direction: Vector2) -> void:
	for child in self.get_children():
		if child is BookshelfTile:
			child.shift(direction)
		else:
			push_warning("Level controler encountered a non-tile child under the level node")
	print(LevelInfo.level)

	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ShiftUp"):
		shift_all(Vector2.UP)
	elif event.is_action_pressed("ShiftDown"):
		shift_all(Vector2.DOWN)
	elif event.is_action_pressed("ShiftLeft"):
		shift_all(Vector2.LEFT)
	elif event.is_action_pressed("ShiftRight"):
		shift_all(Vector2.RIGHT)
