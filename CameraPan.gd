extends Camera2D

const ANIMLENGTH: float = 0.7

var animTargetPos: Vector2 = Vector2(0, 0)
var animStartPos: Vector2 = Vector2(0, 0)
var _animProgress: float = -1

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
		_animProgress = -1
		return
	if _animProgress == -1: return
	step_animation_progress(delta)
	position = animStartPos.lerp(animTargetPos, _animProgress**2 * (6*_animProgress**3 - 15*_animProgress**2 + 10*_animProgress))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
