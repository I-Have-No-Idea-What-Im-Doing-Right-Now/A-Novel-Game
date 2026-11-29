extends Button

@export var level: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var levelsUnlocked = PlayerSave.data.get("levels_unlocked")
	if levelsUnlocked is Array:
		if not levelsUnlocked.has(level): disabled = true

func _pressed() -> void:
	if not disabled:
		assert(load("res://Scenes/level_%d.tscn" % level), "Could not find file for level %d" % level)
		get_tree().change_scene_to_file("res://Scenes/level_%d.tscn" % level)
