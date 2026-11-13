extends Button

@export var level: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var levelsUnlocked = PlayerSave.data.get("levels_unlocked")
	if levelsUnlocked is Array:
		if not levelsUnlocked.has(level): disabled = true
