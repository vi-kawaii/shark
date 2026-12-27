extends Control

class_name Wheel

@onready var pause = $"../Pause"


func _ready() -> void:
	visible = false


func _input(e: InputEvent) -> void:
	if pause.visible:
		return

	if e is InputEventKey and not e.echo:
		if e.keycode == KEY_TAB:
			visible = e.pressed
