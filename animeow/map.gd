extends Node3D

@onready var first := preload("res://map/first.tscn").instantiate()

@onready var camera := preload("res://camera.tscn").instantiate()
@onready var player := preload("res://player.tscn").instantiate()

@onready var hud := preload("res://hud.tscn").instantiate()
@onready var environment := preload("res://environment.tscn").instantiate()

func _ready() -> void:
	add_child(first)

	add_child(camera)
	player.camera = camera
	add_child(player)

	add_child(hud)
	add_child(environment)
