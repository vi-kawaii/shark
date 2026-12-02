extends Node

var hud := preload("res://ui/hud.tscn").instantiate()
var crosshair := ui_crosshair.new()

func _ready() -> void:
	add_child(hud)
	add_child(crosshair)
