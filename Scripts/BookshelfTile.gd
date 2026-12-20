@tool
@abstract
extends Node2D
class_name BookshelfTile

const ANIMLENGTH: float = 0.1

@abstract func shift(direction: Vector2)

@export var gridPos = Vector2i(0, 0):
	set(value):
		gridPos = value
		position = LevelInfo.get_cell_world_position(value.x, value.y)

var animTargetPos: Vector2 = Vector2(0, 0)
var animStartPos: Vector2 = Vector2(0, 0)
var _animProgress: float = -1
var paths: Array[BookshelfPath] = []
var timesShifted: int = 0
@export var maxShifts: int = -1
@export var enabled: bool = true

func trigger_shift(direction: Vector2) -> void:
	if not enabled: return
	var normalizedDirection: Vector2i = direction.normalized()
	assert(normalizedDirection in [Vector2i(1,0), Vector2i(0,1), Vector2i(-1,0), Vector2i(0, -1)], "Invalid direction passed to trigger_shift")
	timesShifted += 1
	if timesShifted >= maxShifts and maxShifts > 0:
		enabled = false
		return
	shift(normalizedDirection)

func clearpaths() -> void:
	if paths.is_empty(): return
	for i in range(paths.size()):
		paths[i].delete()
	paths.clear()

func start_animation(nextPosition: Vector2) -> bool:
	if nextPosition == animTargetPos:
		return false
	position = animTargetPos # Teleport to the end position of last animation if needed
	animStartPos = position # Make the animation interpolate from the current position
	animTargetPos = nextPosition # Make the target position for the animation the passed value
	_animProgress = 0
	return true

func step_animation_progress(delta: float) -> void:
	_animProgress += delta / ANIMLENGTH
	_animProgress = clampf(_animProgress, 0, 1)

func process_animation(delta: float) -> void:
	if _animProgress == 1:
		clearpaths()
		_animProgress = -1
		return
	if _animProgress == -1: return
	step_animation_progress(delta)
	position = animStartPos.lerp(animTargetPos, _animProgress**2 * (6*_animProgress**3 - 15*_animProgress**2 + 10*_animProgress))

func _ready() -> void:
	if Engine.is_editor_hint(): return
	LevelInfo.set_level_cell(self, gridPos.x, gridPos.y)
	position = LevelInfo.get_cell_world_position(gridPos.x, gridPos.y)
	animTargetPos = position

func _process(delta: float) -> void:
	if Engine.is_editor_hint(): return
	process_animation(delta)
