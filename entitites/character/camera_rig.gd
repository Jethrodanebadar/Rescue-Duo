extends Node3D

@export var target: Node3D
@export var target_offset: Vector3 = Vector3(0.0, 1.0, 0.0) # Center on torso, not feet
@export var follow_speed_xz: float = 12.0                   # Set high or 0 for rigid lock
@export var follow_speed_y: float = 5.0                     # Slower to damp step/jump jitter

func _ready() -> void:
	top_level = true
	if target == null:
		target = get_parent() as Node3D
	if target != null:
		global_position = target.global_position + target_offset

func _process(delta: float) -> void:
	if target == null:
		return

	# Use get_global_transform_interpolated().origin if 3D Physics Interpolation is enabled
	var desired_pos: Vector3 = target.global_position + target_offset

	if follow_speed_xz <= 0.0:
		global_position.x = desired_pos.x
		global_position.z = desired_pos.z
	else:
		var weight_xz: float = 1.0 - exp(-follow_speed_xz * delta)
		global_position.x = lerpf(global_position.x, desired_pos.x, weight_xz)
		global_position.z = lerpf(global_position.z, desired_pos.z, weight_xz)

	var weight_y: float = 1.0 - exp(-follow_speed_y * delta)
	global_position.y = lerpf(global_position.y, desired_pos.y, weight_y)
