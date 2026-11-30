extends Label
class_name TimerControler

var currentTime: float
var startTime: float
@export var lowTimeFlash: ColorRect
@export var player: PlayerControler

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startTime = float(text)
	currentTime = startTime

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	currentTime -= delta
	
	(lowTimeFlash.material as ShaderMaterial).set_shader_parameter("timeLeft", currentTime)
	text = str(currentTime).pad_decimals(1)
	if currentTime <= 0.0:
		text = "0"
		player.takeInput = false
		
	if currentTime < -1:
		get_tree().change_scene_to_file("res://Scenes/Menus/LevelSelect.tscn")
