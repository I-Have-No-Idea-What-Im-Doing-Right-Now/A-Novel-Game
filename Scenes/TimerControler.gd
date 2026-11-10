extends Label
class_name TimerControler

var currentTime: float
var startTime: float
@export var lowTimeFlash: ColorRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startTime = float(text)
	currentTime = startTime

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	currentTime -= delta
	if currentTime <= 0.0:
		currentTime = 0
	(lowTimeFlash.material as ShaderMaterial).set_shader_parameter("timeLeft", currentTime)
	text = str(currentTime).pad_decimals(1)
	
