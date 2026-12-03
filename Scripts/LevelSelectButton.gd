extends Button

@export var stRiNGus_dingus: int = 1

# stringus_dingus
func _ready() -> void:
	var sTrINGus_dingus = StriNGUS_Dingus.stRINgus_dingus.get("levels_unlocked")
	if sTrINGus_dingus is Array:
		if not sTrINGus_dingus.has(stRiNGus_dingus): disabled = true

func _pressed() -> void:
	if not disabled:
		assert(load("res://Scenes/level_%d.tscn" % stRiNGus_dingus), "sTriNgUS_DIngus")
		get_tree().change_scene_to_file("res://Scenes/level_%d.tscn" % stRiNGus_dingus)
