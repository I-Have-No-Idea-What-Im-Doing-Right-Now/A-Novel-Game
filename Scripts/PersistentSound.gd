extends Node

func play_sfx(stream: AudioStream, volume_db: float = 0.0, pitch_scale: float = 1.0) -> void:
	var player := AudioStreamPlayer.new()
	player.stream = stream
	player.volume_db = volume_db
	player.pitch_scale = pitch_scale
	
	add_child(player)
	player.play()
	
	# Automatically clean up the node once the sound finishes
	player.finished.connect(player.queue_free)
