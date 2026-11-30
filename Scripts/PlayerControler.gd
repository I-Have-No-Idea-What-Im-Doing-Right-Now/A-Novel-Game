@tool
extends Node2D
class_name PlayerControler

const ANIMLENGTH: float = 0.05
var takeInput: bool = true
@export var sprite: AnimatedSprite2D
@export var levelToUnlock: int = 2

@export var gridPos = Vector2i(0, 0):
	set(value):
		gridPos = value
		position = LevelInfo.get_cell_world_position(value.x, value.y)

var _animProgress: float = -1
var animStartPos: Vector2
var targetPos: Vector2

var timeSinceInput: float = 0

const stepSfx: Array[AudioStream] = [
	preload("res://Sounds/SFX/Footstep0.wav"),
	preload("res://Sounds/SFX/Footstep1.wav"),
	preload("res://Sounds/SFX/Footstep2.wav"),
	preload("res://Sounds/SFX/Footstep3.wav"),
	preload("res://Sounds/SFX/Footstep4.wav"),
	]

const winSfx: AudioStream = preload("res://Sounds/SFX/Win.wav")

func start_animation(nextPosition: Vector2) -> bool:
	if nextPosition == targetPos:
		return false
	position = targetPos # Teleport to the end position of last animation if needed
	animStartPos = position # Make the animation interpolate from the current position
	targetPos = nextPosition # Make the target position for the animation the passed value
	_animProgress = 0
	return true

func step_animation_progress(delta: float) -> void:
	_animProgress += delta / ANIMLENGTH
	_animProgress = clampf(_animProgress, 0, 1)


func process_animation(delta: float) -> void:
	if _animProgress == 1:
		_animProgress = -1
		sprite.frame = (sprite.frame + 1) % 4
		return
	if _animProgress == -1: return
	step_animation_progress(delta)
	position = animStartPos.lerp(targetPos, _animProgress**2 * (6*_animProgress**3 - 15*_animProgress**2 + 10*_animProgress))

func process_input(delta: float) -> void:
	if not takeInput: return
	
	const repeatDelay: float = 0.35
	
	timeSinceInput += delta
	if Input.is_action_just_pressed("MoveUp", true):
		timeSinceInput = 0
		move(Vector2.UP)
	elif Input.is_action_just_pressed("MoveDown", true):
		timeSinceInput = 0
		move(Vector2.DOWN)
	elif Input.is_action_just_pressed("MoveLeft", true):
		timeSinceInput = 0
		move(Vector2.LEFT)
	elif Input.is_action_just_pressed("MoveRight", true):
		timeSinceInput = 0
		move(Vector2.RIGHT)
	
	var shouldRepeat: bool = timeSinceInput >= repeatDelay and _animProgress == -1
	if Input.is_action_pressed("MoveUp", true) and shouldRepeat:
		move(Vector2.UP)
	elif Input.is_action_pressed("MoveDown", true) and shouldRepeat:
		move(Vector2.DOWN)
	elif Input.is_action_pressed("MoveLeft", true) and shouldRepeat:
		move(Vector2.LEFT)
	elif Input.is_action_pressed("MoveRight", true) and shouldRepeat:
		move(Vector2.RIGHT)

func move(direction: Vector2):
	var fx: AudioStream = stepSfx.pick_random()
	
	var newGridPos = gridPos + Vector2i(direction.normalized())
	if (not LevelInfo.cell_is_in_bounds(newGridPos.x, newGridPos.y)): return
	
	var nextCell = LevelInfo.get_level_cell(newGridPos.x, newGridPos.y)
	if (nextCell != null) and not nextCell is FinishTile : return
	
	if nextCell is FinishTile:
		var levels = PlayerSave.data.get("levels_unlocked")
		if levels is Array:
			if not levels.has(levelToUnlock): levels.append(levelToUnlock)
		PersistentSound.play_sfx(winSfx)
		get_tree().change_scene_to_file("res://Scenes/Menus/LevelSelect.tscn")
		return
	
	LevelInfo.clear_level_cell(gridPos.x, gridPos.y)
	gridPos = newGridPos
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
	start_animation(LevelInfo.get_cell_world_position(gridPos.x, gridPos.y))
	var audioPlayer := AudioStreamPlayer.new()
	audioPlayer.stream = fx
	audioPlayer.finished.connect(audioPlayer.queue_free)
	audioPlayer.volume_db = -25
	add_child(audioPlayer)
	audioPlayer.play()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Engine.is_editor_hint(): return
	position = LevelInfo.get_cell_world_position(gridPos.x, gridPos.y)
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
	animStartPos = position
	targetPos = position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Engine.is_editor_hint(): return
	process_animation(delta)
	process_input(delta)
