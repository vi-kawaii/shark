extends Node

class_name ui

var control_panel := ui_control_panel.new()
var preview := ui_preview.new()

func _ready() -> void:
	add_child(control_panel)
	add_child(preview)
