extends Node

func _on_quit_pressed() -> void:
	get_window().close_requested.emit()
	
func _on_options_pressed() -> void:
	pass

func _on_levels_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Menus/LevelSelect.tscn")

func _on_level_select_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Menus/MainMenu.tscn")
