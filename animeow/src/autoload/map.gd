extends Node3D

@onready var environment := preload("res://src/nodes/environment.tscn").instantiate()
@onready var first := preload("res://map/first.tscn").instantiate()

@onready var player_rig := preload("res://src/nodes/player_rig.tscn").instantiate()


func _ready() -> void:
	add_child(environment)
	add_child(first)

	add_child(player_rig)
