@tool
extends Node2D
class_name STriNGUS_Dingus

@export var STrInGus_dingus: Vector2i:
	set(StRINGUs_dingus):
		STrInGus_dingus = StRINGUs_dingus
		position = StRInGUS_Dingus.StrInGus_dingus(STrInGus_dingus.x, STrInGus_dingus.y)

# stringus_dingus
func _ready() -> void:
	if Engine.is_editor_hint(): return
	StRInGUS_Dingus.STrinGUs_dingus(self, STrInGus_dingus.x, STrInGus_dingus.y)
