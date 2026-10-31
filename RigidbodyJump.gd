extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Runs when an input is made that was not handled by
# another part of the game like UI
func _unhandled_input(event: InputEvent) -> void:
	# Only do stuff for keyboard inputs
	if event is InputEventKey:
		# Check if it was a keydown and not a repeat from holding key
		if event.is_pressed() and not event.is_echo():
			# Check if it was the space key
			if event.keycode == KEY_SPACE:
				# Add an impule to push the rigidbody up
				# Note that whenever possible physics should
				# be handled in _physics_process but this is just
				# an example
				self.linear_velocity = Vector2.UP * 500
