extends Camera2D

const ANIMLENGTH: float = 0.7

var animTargetPos: Vector2 = Vector2(0, 0)
var animStartPos: Vector2 = Vector2(0, 0)
var _animProgress: float = -1

@export var player: Node2D

func inverse_smootherstep(target_y: float, iterations: int = 5) -> float:
	# Inverse approximation of the smootherstep easing used for camera animation
	target_y = clamp(target_y, 0.0, 1.0)
	if target_y <= 0.0: return 0.0
	if target_y >= 1.0: return 1.0
	
	var t = target_y # Initial guess
	
	for i in range(iterations): # Repeat to converge on an approximation
		var f = t * t * t * (t * (6.0 * t - 15.0) + 10.0) - target_y # Function minus target_y
		var df = 30.0 * t * t * (1.0 - t) * (1.0 - t) # Derivitave of smootherstep
		
		if abs(df) < 0.00001: # Break to avoid divide by zeros
			break
			
		t = clamp(t - f / df, 0.0, 1.0) # Slide down tangent line until it hits x axis
		
	return t

func start_animation(nextPosition: Vector2) -> bool:
	if nextPosition == animTargetPos:
		return false
	animTargetPos = nextPosition # Make the target position for the animation the passed value
	if _animProgress == -1:
		animStartPos = position # Make the animation interpolate from the current position
		_animProgress = 0
	else:
		if animStartPos == animTargetPos: _animProgress = 1
		else:
			_animProgress = inverse_smootherstep((position - animStartPos).length() / (animTargetPos - animStartPos).length())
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
	if position.distance_to(player.position) >= 350:
		start_animation(player.position)
	process_animation(delta)
