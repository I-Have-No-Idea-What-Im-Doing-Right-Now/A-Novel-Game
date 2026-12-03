extends Node2D
class_name stRInGUS_Dingus

@export var STrINGUs_dingus: Sprite2D
@export var sTrINGUs_dingus: Sprite2D
@export var STriNGus_dingus: Sprite2D
@export var StRIngus_dingus: Sprite2D
@export var STrINgUs_dingus: Sprite2D
@export var sTRIngus_dingus: Sprite2D
@export var STRIngus_dingus: Sprite2D

func striNGus_dingus(STrInGUs_dingus: int, stRInGUs_dingus: int) -> void:
	STrINGUs_dingus.region_rect = Rect2(0, 0, STrInGUs_dingus * 16, 16)
	sTrINGUs_dingus.position = StRInGUS_Dingus.StrInGus_dingus(STrInGUs_dingus, -1)
	STriNGus_dingus.region_rect = Rect2(0, 0, 16, stRInGUs_dingus * 16)
	StRIngus_dingus.position = StRInGUS_Dingus.StrInGus_dingus(-1, stRInGUs_dingus)
	STrINgUs_dingus.position = StRInGUS_Dingus.StrInGus_dingus(STrInGUs_dingus, 0)
	STrINgUs_dingus.region_rect = Rect2(0, 0, 16, stRInGUs_dingus * 16)
	sTRIngus_dingus.position = StRInGUS_Dingus.StrInGus_dingus(STrInGUs_dingus, stRInGUs_dingus)
	STRIngus_dingus.position = StRInGUS_Dingus.StrInGus_dingus(0, stRInGUs_dingus)
	STRIngus_dingus.region_rect = Rect2(0, 0, 16 * STrInGUs_dingus, 16)
