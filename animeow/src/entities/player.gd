extends Character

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

var crouching: bool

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
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	_capsule = $CollisionShape3D.shape as CapsuleShape3D
	_default_height = _capsule.height

	camera.cam.make_current()
	camera.aim_mode = false
	camera.target_offset.y = get_camera_height(false)

	weapon.fired.connect(on_weapon_fired)


func _process(_delta: float) -> void:
	handle_input()


func _physics_process(delta: float) -> void:
	_handle_crouch()

	handle_horizontal(delta)
	handle_vertical(delta)

	move_and_slide()


func on_weapon_fired() -> void:
	var hit := Aim.hit_from_perspective_of(camera, $Marker3D, [get_rid()])

	if not hit:
		return

	Aim.dmg_with(weapon)


func handle_input() -> void:
	if Input.is_action_just_pressed("pistol_chosen"):
		weapon.switch(inventory.select(0))

	if Input.is_action_just_pressed("rifle_chosen"):
		weapon.switch(inventory.select(1))

	if Input.is_action_just_pressed("sniper_chosen"):
		weapon.switch(inventory.select(2))

	if Input.is_action_just_pressed("reload"):
		weapon.reload()

	if Input.is_action_pressed("fire"):
		weapon.fire()

	if Input.is_action_just_pressed("aim"):
		camera.aim_mode = true

	if Input.is_action_just_released("aim"):
		camera.aim_mode = false


func get_speed(mode: MoveMode) -> float:
	match mode:
		MoveMode.CROUCH:
			return crouch_speed

		MoveMode.RUN:
			return run

		_:
			return walk


func get_capsule_height(default_height: float, is_crouching: bool) -> float:
	if is_crouching:
		return default_height * height_ratio

	return default_height


func get_camera_height(is_crouching: bool) -> float:
	if is_crouching:
		return camera_height

	return stand_camera_height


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


func handle_horizontal(delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")

	var direction := camera.get_yaw_basis() * Vector3(input_dir.x, 0, input_dir.y)
	direction = direction.normalized()

	if direction.length() > 0.1:
		var s := get_speed(_current_move_mode())

		var accel: float
		if is_on_floor():
			accel = acceleration

		else:
			accel = air_acceleration

		velocity = apply_horizontal(direction, s, accel, delta)

	elif is_on_floor():
		velocity = apply_friction(delta)


func _current_move_mode() -> MoveMode:
	if crouching:
		return MoveMode.CROUCH

	if Input.is_action_pressed("sprint"):
		return MoveMode.RUN

	return MoveMode.WALK


func handle_vertical(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	elif Input.is_action_just_pressed("jump"):
		if not crouching:
			velocity.y = jump_velocity
