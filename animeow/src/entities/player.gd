extends CharacterBody3D

class_name Player

enum MoveMode {
	WALK,
	RUN,
	CROUCH,
}

@export var walk := 5.0
@export var run := 9.0
@export var crouch_speed := 2.5

@export var jump_velocity := 5.5
@export var acceleration := 12.0
@export var air_acceleration := 4.0
@export var friction := 14.0
@export var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

@export var height_ratio := 0.5
@export var stand_camera_height := 0.3
@export var camera_height := -0.1

@export var camera: Camera
@export var weapon: Weapon
@export var inventory: Inventory

var crouching := false

var is_active: bool

var idxs: Array[int]
var _default_height: float
var _capsule: CapsuleShape3D


func _ready() -> void:
	#idxs = Loading.append_array([
	#	"res://player/test_huge.png",
	#	"res://player/test_huge2.png",
	#	"res://player/test_huge3.png"
	#])
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	_capsule = $CollisionShape3D.shape as CapsuleShape3D
	_default_height = _capsule.height

	camera.cam.make_current()
	camera.aim_mode = false
	camera.target_offset.y = get_camera_height(false)


func _physics_process(delta: float) -> void:
	_handle_crouch()
	_handle_horizontal(delta)
	_handle_vertical(delta)
	move_and_slide()


func _input(e: InputEvent) -> void:
	if e is InputEventKey and e.pressed and not e.echo:
		if e.keycode >= KEY_1 and e.keycode <= KEY_9:
			var selected := inventory.select(e.keycode - KEY_1)
			if selected != null:
				weapon.switch(selected)
		elif e.keycode == KEY_R:
			weapon.reload()
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
		if e.pressed:
			var gun_marker: Marker3D
			var from := gun_marker.global_position
			var to: Vector3 = camera.cam.global_position - camera.cam.global_basis.z * 100.0
			var player_from: Vector3 = camera.cam.global_position
			if Aim.check(from, to, player_from):
				weapon.fire()
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_RIGHT:
		camera.aim_mode = e.pressed


func get_speed(mode: MoveMode) -> float:
	match mode:
		MoveMode.CROUCH:
			return crouch_speed
		MoveMode.RUN:
			return run
		_:
			return walk


func get_capsule_height(default_height: float, is_crouching: bool) -> float:
	return default_height * (height_ratio if is_crouching else 1.0)


func get_camera_height(is_crouching: bool) -> float:
	return camera_height if is_crouching else stand_camera_height


func apply_gravity(delta: float) -> Vector3:
	velocity.y -= gravity * delta
	return velocity


func apply_horizontal(direction: Vector3, s: float, accel: float, delta: float) -> Vector3:
	if direction.length() > 0.1:
		var target := direction * s
		var step := accel * delta * s
		velocity.x = move_toward(velocity.x, target.x, step)
		velocity.z = move_toward(velocity.z, target.z, step)
	return velocity


func apply_friction(delta: float) -> Vector3:
	velocity.x = move_toward(velocity.x, 0.0, friction * delta)
	velocity.z = move_toward(velocity.z, 0.0, friction * delta)
	return velocity


func _handle_crouch() -> void:
	var want_crouch := Input.is_action_pressed("crouch")
	if want_crouch == crouching:
		return

	crouching = want_crouch
	_capsule.height = get_capsule_height(_default_height, crouching)
	camera.target_offset.y = get_camera_height(crouching)


func _handle_horizontal(delta) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction: Vector3 = (camera.get_yaw_basis() * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direction.length() > 0.1:
		var s := get_speed(_current_move_mode())
		var accel: float = acceleration if is_on_floor() else air_acceleration
		velocity = apply_horizontal(direction, s, accel, delta)
	elif is_on_floor():
		velocity = apply_friction(delta)


func _current_move_mode() -> MoveMode:
	if crouching:
		return MoveMode.CROUCH
	if Input.is_action_pressed("sprint"):
		return MoveMode.RUN
	return MoveMode.WALK


func _handle_vertical(delta) -> void:
	if not is_on_floor():
		velocity = apply_gravity(delta)
	elif Input.is_action_just_pressed("jump") and not crouching:
		velocity.y = jump_velocity
