extends Control

class_name Pause

@onready var wheel = $"../Wheel"


func _ready() -> void:
	visible = false

	%exit.pressed.connect(
		func():
			get_tree().quit(),
	)

	%continue.pressed.connect(
		func():
			visible = false,
	)

	visibility_changed.connect(
		func():
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if visible else Input.MOUSE_MODE_CAPTURED,
	)


func _input(e: InputEvent) -> void:
	if wheel.visible:
		return

	if e is InputEventKey and e.pressed and not e.echo:
		if e.keycode == KEY_ESCAPE:
			visible = not visible
