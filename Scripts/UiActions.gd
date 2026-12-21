extends Node

func _on_quit_pressed() -> void:
	get_window().close_requested.emit()
