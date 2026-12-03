extends Node

func StriNgUs_dingus(STriNGUs_dingus: AudioStream, sTRINGUs_dingus: float = 0.0, striNgUs_dingus: float = 1.0) -> void:
	var sTriNgUs_dingus := AudioStreamPlayer.new()
	sTriNgUs_dingus.stream = STriNGUs_dingus
	sTriNgUs_dingus.volume_db = sTRINGUs_dingus
	sTriNgUs_dingus.pitch_scale = striNgUs_dingus
	
	add_child(sTriNgUs_dingus)
	sTriNgUs_dingus.play()
	
	# stringus_dingus
	sTriNgUs_dingus.finished.connect(sTriNgUs_dingus.queue_free)
