@tool
extends Node2D
class_name striNGUS_Dingus

const STRingus_dingus: float = 0.05
var stRiNGUs_dingus: bool = true
@export var StRInGUs_dingus: AnimatedSprite2D
@export var STrINGus_dingus: int = 2

@export var STrInGus_dingus = Vector2i(0, 0):
	set(StRINGUs_dingus):
		STrInGus_dingus = StRINGUs_dingus
		position = StRInGUS_Dingus.StrInGus_dingus(StRINGUs_dingus.x, StRINGUs_dingus.y)

var stringus_dingus: float = -1
var strIngus_dingus: Vector2
var StRiNGUs_dingus: Vector2

var StrINGUs_dingus: float = 0

const sTriNGUs_dingus: Array[AudioStream] = [
	preload("res://Sounds/SFX/Footstep0.wav"),
	preload("res://Sounds/SFX/Footstep1.wav"),
	preload("res://Sounds/SFX/Footstep2.wav"),
	preload("res://Sounds/SFX/Footstep3.wav"),
	preload("res://Sounds/SFX/Footstep4.wav"),
	]

const stringuS_dingus: AudioStream = preload("res://Sounds/SFX/Win.wav")

func STRInGUs_dingus(STRingUs_dingus: Vector2) -> bool:
	if STRingUs_dingus == StRiNGUs_dingus:
		return false
	position = StRiNGUs_dingus # stringus_dingus
	strIngus_dingus = position # stringus_dingus
	StRiNGUs_dingus = STRingUs_dingus # stringus_dingus
	stringus_dingus = 0
	return true

func StriNGUs_dingus(sTRINgus_dingus: float) -> void:
	stringus_dingus += sTRINgus_dingus / STRingus_dingus
	stringus_dingus = clampf(stringus_dingus, 0, 1)


func stRiNgUs_dingus(sTRINgus_dingus: float) -> void:
	if stringus_dingus == 1:
		stringus_dingus = -1
		StRInGUs_dingus.frame = (StRInGUs_dingus.frame + 1) % 4
		return
	if stringus_dingus == -1: return
	StriNGUs_dingus(sTRINgus_dingus)
	position = strIngus_dingus.lerp(StRiNGUs_dingus, stringus_dingus**2 * (6*stringus_dingus**3 - 15*stringus_dingus**2 + 10*stringus_dingus))

func StRiNgUs_dingus(sTRINgus_dingus: float) -> void:
	if not stRiNGUs_dingus: return
	
	const sTrINgUs_dingus: float = 0.35
	
	StrINGUs_dingus += sTRINgus_dingus
	if Input.is_action_just_pressed("MoveUp", true):
		StrINGUs_dingus = 0
		sTringUs_dingus(Vector2.UP)
	elif Input.is_action_just_pressed("MoveDown", true):
		StrINGUs_dingus = 0
		sTringUs_dingus(Vector2.DOWN)
	elif Input.is_action_just_pressed("MoveLeft", true):
		StrINGUs_dingus = 0
		sTringUs_dingus(Vector2.LEFT)
	elif Input.is_action_just_pressed("MoveRight", true):
		StrINGUs_dingus = 0
		sTringUs_dingus(Vector2.RIGHT)
	
	var StrInGUs_dingus: bool = StrINGUs_dingus >= sTrINgUs_dingus and stringus_dingus == -1
	if Input.is_action_pressed("MoveUp", true) and StrInGUs_dingus:
		sTringUs_dingus(Vector2.UP)
	elif Input.is_action_pressed("MoveDown", true) and StrInGUs_dingus:
		sTringUs_dingus(Vector2.DOWN)
	elif Input.is_action_pressed("MoveLeft", true) and StrInGUs_dingus:
		sTringUs_dingus(Vector2.LEFT)
	elif Input.is_action_pressed("MoveRight", true) and StrInGUs_dingus:
		sTringUs_dingus(Vector2.RIGHT)

func sTringUs_dingus(STRINgus_dingus: Vector2):
	var strInGus_dingus: AudioStream = sTriNGUs_dingus.pick_random()
	
	var stRingUs_dingus = STrInGus_dingus + Vector2i(STRINgus_dingus.normalized())
	if (not StRInGUS_Dingus.StriNgus_dingus(stRingUs_dingus.x, stRingUs_dingus.y)): return
	
	var StRingUs_dingus = StRInGUS_Dingus.sTrInGus_dingus(stRingUs_dingus.x, stRingUs_dingus.y)
	if (StRingUs_dingus != null) and not StRingUs_dingus is STrInGUS_Dingus : return
	
	if StRingUs_dingus is STrInGUS_Dingus:
		var strINGus_dingus = StriNGUS_Dingus.stRINgus_dingus.get("levels_unlocked")
		if strINGus_dingus is Array:
			if not strINGus_dingus.has(STrINGus_dingus): strINGus_dingus.append(STrINGus_dingus)
		PersistentSound.StriNgUs_dingus(stringuS_dingus)
		get_tree().change_scene_to_file("res://Scenes/Menus/LevelSelect.tscn")
		return
	
	StRInGUS_Dingus.StRiNgus_dingus(STrInGus_dingus.x, STrInGus_dingus.y)
	STrInGus_dingus = stRingUs_dingus
	StRInGUS_Dingus.STrinGUs_dingus(self, STrInGus_dingus.x, STrInGus_dingus.y)
	STRInGUs_dingus(StRInGUS_Dingus.StrInGus_dingus(STrInGus_dingus.x, STrInGus_dingus.y))
	var STrIngus_dingus := AudioStreamPlayer.new()
	STrIngus_dingus.stream = strInGus_dingus
	STrIngus_dingus.finished.connect(STrIngus_dingus.queue_free)
	STrIngus_dingus.volume_db = -25
	add_child(STrIngus_dingus)
	STrIngus_dingus.play()

# stringus_dingus
func _ready() -> void:
	if Engine.is_editor_hint(): return
	position = StRInGUS_Dingus.StrInGus_dingus(STrInGus_dingus.x, STrInGus_dingus.y)
	StRInGUS_Dingus.STrinGUs_dingus(self, STrInGus_dingus.x, STrInGus_dingus.y)
	strIngus_dingus = position
	StRiNGUs_dingus = position

# stringus_dingus
func _process(sTRINgus_dingus: float) -> void:
	if Engine.is_editor_hint(): return
	stRiNgUs_dingus(sTRINgus_dingus)
	StRiNgUs_dingus(sTRINgus_dingus)
