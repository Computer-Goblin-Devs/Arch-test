
extends Camera3D

# Movement settings
@export var move_speed: float = 10.0
@export var sprint_multiplier: float = 2.0
@export var acceleration: float = 20.0
@export var deceleration: float = 15.0

# Look settings
@export var mouse_sensitivity: float = 0.003
@export var max_pitch: float = 89.0

# Internal state
var velocity: Vector3 = Vector3.ZERO
var pitch: float = 0.0
var yaw: float = 0.0
var mouse_captured: bool = false

func _ready() -> void:
	# Initialize rotation
	pitch = rotation.x
	yaw = rotation.y

func _input(event: InputEvent) -> void:
	# Toggle mouse capture with right click
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			if event.pressed:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
				mouse_captured = true
			else:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
				mouse_captured = false
	
	# Handle mouse movement
	if event is InputEventMouseMotion and mouse_captured:
		yaw -= event.relative.x * mouse_sensitivity
		pitch -= event.relative.y * mouse_sensitivity
		pitch = clamp(pitch, deg_to_rad(-max_pitch), deg_to_rad(max_pitch))

func _process(delta: float) -> void:
	# Apply rotation
	rotation.x = pitch
	rotation.y = yaw
	
	# Get input direction
	var input_dir = Vector3.ZERO
	
	if mouse_captured:
		if Input.is_key_pressed(KEY_W):
			input_dir.z -= 1
		if Input.is_key_pressed(KEY_S):
			input_dir.z += 1
		if Input.is_key_pressed(KEY_A):
			input_dir.x -= 1
		if Input.is_key_pressed(KEY_D):
			input_dir.x += 1
		if Input.is_key_pressed(KEY_E) or Input.is_key_pressed(KEY_Q):
			if Input.is_key_pressed(KEY_E):
				input_dir.y += 1
			if Input.is_key_pressed(KEY_Q):
				input_dir.y -= 1
	
	# Normalize input to prevent faster diagonal movement
	if input_dir.length() > 0:
		input_dir = input_dir.normalized()
	
	# Apply sprint modifier
	var current_speed = move_speed
	if Input.is_key_pressed(KEY_SHIFT):
		current_speed *= sprint_multiplier
	
	# Transform input to camera's local space
	var direction = transform.basis * input_dir
	
	# Calculate target velocity
	var target_velocity = direction * current_speed
	
	# Smoothly interpolate velocity
	if input_dir.length() > 0:
		velocity = velocity.lerp(target_velocity, acceleration * delta)
	else:
		velocity = velocity.lerp(Vector3.ZERO, deceleration * delta)
	
	# Apply movement
	global_position += velocity * delta

func _exit_tree() -> void:
	# Release mouse when script is removed
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
