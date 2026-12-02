extends Node3D

@onready var first := preload("res://map/first.tscn").instantiate()
@onready var player := preload("res://player.tscn").instantiate()

func _ready() -> void:
	add_child(first)
	add_child(player)
