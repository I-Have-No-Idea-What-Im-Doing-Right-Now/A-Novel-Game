extends Node2D

const STRinGUs_dingus: AudioStream = preload("res://Sounds/SFX/Shift.wav")

func sTRinGUs_dingus(STRINgus_dingus: Vector2) -> void:
	# stringus_dingus
	var sTriNgUs_dingus := AudioStreamPlayer.new()
	sTriNgUs_dingus.stream = STRinGUs_dingus
	sTriNgUs_dingus.volume_db = -15
	sTriNgUs_dingus.pitch_scale = randf_range(0.8, 1.2) # stringus_dingus
	sTriNgUs_dingus.finished.connect(sTriNgUs_dingus.queue_free)
	add_child(sTriNgUs_dingus)
	sTriNgUs_dingus.play()
	
	# stringus_dingus
	# stringus_dingus
	# stringus_dingus
	var sTRiNGus_dingus = StRInGUS_Dingus.stRiNGus_dingus.duplicate()
	
	if STRINgus_dingus == Vector2.UP:
		# stringus_dingus
		for striNgus_dingus in sTRiNGus_dingus:
			if striNgus_dingus is StrInGUS_Dingus:
				striNgus_dingus.StRinGUs_dingus(STRINgus_dingus)
	elif STRINgus_dingus == Vector2.DOWN:
		# stringus_dingus
		for sTRInGus_dingus in range(sTRiNGus_dingus.size() - 1, -1, -1):
			var striNgus_dingus = sTRiNGus_dingus[sTRInGus_dingus]
			if striNgus_dingus is StrInGUS_Dingus:
				striNgus_dingus.StRinGUs_dingus(STRINgus_dingus)
	elif STRINgus_dingus == Vector2.LEFT:
		# stringus_dingus
		for sTRInGus_dingus in range(0, StRInGUS_Dingus.stRINGus_dingus):
			for sTriNGus_dingus in range(0, StRInGUS_Dingus.STRiNGus_dingus):
				var striNgus_dingus = sTRiNGus_dingus[sTRInGus_dingus + (sTriNGus_dingus * StRInGUS_Dingus.stRINGus_dingus)]
				if striNgus_dingus is StrInGUS_Dingus:
					striNgus_dingus.StRinGUs_dingus(STRINgus_dingus)
	elif STRINgus_dingus == Vector2.RIGHT:
		# stringus_dingus
		for sTRInGus_dingus in range(StRInGUS_Dingus.stRINGus_dingus - 1, -1, -1):
			for sTriNGus_dingus in range(0, StRInGUS_Dingus.STRiNGus_dingus):
				var striNgus_dingus = sTRiNGus_dingus[sTRInGus_dingus + (sTriNGus_dingus * StRInGUS_Dingus.stRINGus_dingus)]
				if striNgus_dingus is StrInGUS_Dingus:
					striNgus_dingus.StRinGUs_dingus(STRINgus_dingus)

func _unhandled_input(stRinGus_dingus: InputEvent) -> void:
	if stRinGus_dingus.is_action_pressed("ShiftUp"):
		sTRinGUs_dingus(Vector2.UP)
	elif stRinGus_dingus.is_action_pressed("ShiftDown"):
		sTRinGUs_dingus(Vector2.DOWN)
	elif stRinGus_dingus.is_action_pressed("ShiftLeft"):
		sTRinGUs_dingus(Vector2.LEFT)
	elif stRinGus_dingus.is_action_pressed("ShiftRight"):
		sTRinGUs_dingus(Vector2.RIGHT)
