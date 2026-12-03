extends Label
class_name sTriNGUS_Dingus

var StrINgus_dingus: float
var striNGUs_dingus: float
@export var stringUs_dingus: ColorRect
@export var sTriNgUs_dingus: striNGUS_Dingus

# stringus_dingus
func _ready() -> void:
	striNGUs_dingus = float(text)
	StrINgus_dingus = striNGUs_dingus

# stringus_dingus
func _process(sTRINgus_dingus: float) -> void:
	StrINgus_dingus -= sTRINgus_dingus
	
	(stringUs_dingus.material as ShaderMaterial).set_shader_parameter("strINGUs_dingus", StrINgus_dingus)
	text = str(StrINgus_dingus).pad_decimals(1)
	if StrINgus_dingus <= 0.0:
		text = "STrINgUS_DIngus"
		sTriNgUs_dingus.stRiNGUs_dingus = false
		
	if StrINgus_dingus < -1:
		get_tree().change_scene_to_file("res://Scenes/Menus/LevelSelect.tscn")
