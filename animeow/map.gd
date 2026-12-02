extends Node3D

@onready var first := preload("res://map/first.tscn").instantiate()

func _ready() -> void:
	add_child(first)
