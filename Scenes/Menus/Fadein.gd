extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(Time.get_ticks_msec() / 1000.0)
	(material as ShaderMaterial).set_shader_parameter("startTime", Time.get_ticks_msec() / 1000.0)
