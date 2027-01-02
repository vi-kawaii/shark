extends Node3D

class_name Camera

@export var target: Node3D:
	set(value):
		target = value
		if is_inside_tree() and target is CollisionObject3D:
			spring_arm.add_excluded_object(target.get_rid())

@export var mouse_sensitivity := 0.002

@export var zoom_step := 0.5
@export var zoom_minimum := 1.5
@export var zoom_maximum := 6.0
@export var zoom_smoothness := 10.0
@export var zoom_initial := 3.0

@export var rot_smoothness := 12.0
@export var pitch_minimum := deg_to_rad(-70)
@export var pitch_maximum := deg_to_rad(60)

@export var fov_normal := 75.0
@export var fov_zoom := 40.0
@export var aim_offset := Vector3(0.7, 0.3, 0.0)
@export var aim_offset_zoom := Vector3(0.5, 0.3, 0.0)
@export var aim_smoothness := 15.0

var zoom_target := 3.0
var zoom_current := 3.0
var yaw_target := 0.0
var yaw_current := 0.0
var pitch_target := 0.0
var pitch_current := 0.0

var target_fov := 75.0
var target_offset := Vector3.ZERO

var aim_mode := false:
	set(x):
		aim_mode = x
		target_fov = fov_zoom if x else fov_normal

		var new_offset := aim_offset_zoom if x else aim_offset

		target_offset.x = new_offset.x
		target_offset.z = new_offset.z

@onready var cam := $SpringArm3D/Camera3D
@onready var spring_arm := $SpringArm3D


func _ready() -> void:
	top_level = true
	process_physics_priority = 100

	if target is CollisionObject3D:
		spring_arm.add_excluded_object(target.get_rid())

	yaw_target = rotation.y
	yaw_current = yaw_target
	pitch_target = spring_arm.rotation.x
	pitch_current = pitch_target

	cam.rotation = Vector3.ZERO
	cam.position = Vector3.ZERO
	cam.fov = fov_normal

	zoom_target = clampf(zoom_initial, zoom_minimum, zoom_maximum)
	zoom_current = zoom_target
	spring_arm.spring_length = zoom_current

	target_fov = fov_normal
	target_offset = aim_offset


func _process(delta: float) -> void:
	if not cam:
		return

	cam.fov = lerpf(cam.fov, target_fov, aim_smoothness * delta)
	spring_arm.position = spring_arm.position.lerp(target_offset, aim_smoothness * delta)


func _physics_process(delta: float) -> void:
	if target:
		global_position = target.global_position

	yaw_current = lerp_angle(yaw_current, yaw_target, delta * rot_smoothness)
	pitch_current = lerpf(pitch_current, pitch_target, delta * rot_smoothness)

	zoom_current = lerpf(zoom_current, zoom_target, delta * zoom_smoothness)

	rotation.y = yaw_current

	spring_arm.rotation.x = pitch_current
	spring_arm.spring_length = zoom_current


func _input(e: InputEvent) -> void:
	if e is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		yaw_target -= e.relative.x * mouse_sensitivity
		pitch_target -= e.relative.y * mouse_sensitivity

		pitch_target = clampf(pitch_target, pitch_minimum, pitch_maximum)

	if e is InputEventMouseButton and e.pressed:
		if e.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom_target = maxf(zoom_target - zoom_step, zoom_minimum)

		elif e.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom_target = minf(zoom_target + zoom_step, zoom_maximum)


func get_yaw_basis() -> Basis:
	var forward = -cam.global_transform.basis.z
	forward.y = 0.0

	if forward.length_squared() < 0.001:
		return Basis.IDENTITY

	return Basis.looking_at(forward.normalized(), Vector3.UP)
