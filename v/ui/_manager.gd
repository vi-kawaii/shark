extends Node

var preview := ui_preview.new()
var control_panel := ui_control_panel.new()

func _ready() -> void:
	add_child(preview)
	add_child(control_panel)
