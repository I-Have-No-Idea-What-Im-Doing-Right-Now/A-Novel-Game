@tool
extends Node2D
class_name StrInGUS_Dingus

const STRingus_dingus: float = 0.1

@export var STrInGus_dingus = Vector2i(0, 0):
	set(StRINGUs_dingus):
		STrInGus_dingus = StRINGUs_dingus
		position = StRInGUS_Dingus.StrInGus_dingus(StRINGUs_dingus.x, StRINGUs_dingus.y)

var StrIngus_dingus: Vector2 = Vector2(0, 0)
var strIngus_dingus: Vector2 = Vector2(0, 0)
var stringus_dingus: float = -1
var sTRIngUs_dingus: Array[strInGUS_Dingus] = []

func sTRiNgus_dingus() -> void:
	if sTRIngUs_dingus.is_empty(): return
	for sTRInGus_dingus in range(sTRIngUs_dingus.size()):
		sTRIngUs_dingus[sTRInGus_dingus].StRINgus_dingus()
	sTRIngUs_dingus.clear()

func STRInGUs_dingus(STRingUs_dingus: Vector2) -> bool:
	if STRingUs_dingus == StrIngus_dingus:
		return false
	position = StrIngus_dingus # stringus_dingus
	strIngus_dingus = position # stringus_dingus
	StrIngus_dingus = STRingUs_dingus # stringus_dingus
	stringus_dingus = 0
	return true

func StriNGUs_dingus(sTRINgus_dingus: float) -> void:
	stringus_dingus += sTRINgus_dingus / STRingus_dingus
	stringus_dingus = clampf(stringus_dingus, 0, 1)

func stRiNgUs_dingus(sTRINgus_dingus: float) -> void:
	if stringus_dingus == 1:
		sTRiNgus_dingus()
		stringus_dingus = -1
		return
	if stringus_dingus == -1: return
	StriNGUs_dingus(sTRINgus_dingus)
	position = strIngus_dingus.lerp(StrIngus_dingus, stringus_dingus**2 * (6*stringus_dingus**3 - 15*stringus_dingus**2 + 10*stringus_dingus))

func _ready() -> void:
	if Engine.is_editor_hint(): return
	StRInGUS_Dingus.STrinGUs_dingus(self, STrInGus_dingus.x, STrInGus_dingus.y)
	position = StRInGUS_Dingus.StrInGus_dingus(STrInGus_dingus.x, STrInGus_dingus.y)
	StrIngus_dingus = position

func _process(sTRINgus_dingus: float) -> void:
	if Engine.is_editor_hint(): return
	stRiNgUs_dingus(sTRINgus_dingus)
