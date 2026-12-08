extends Node3D

@onready var camera := preload("res://src/nodes/camera.tscn").instantiate()
@onready var player: Player = preload("res://src/nodes/player.tscn").instantiate()
@onready var inventory := preload("res://src/nodes/inventory.tscn").instantiate()
@onready var weapon := preload("res://src/nodes/weapon.tscn").instantiate()
@onready var hud := preload("res://src/nodes/hud.tscn").instantiate()


func _ready() -> void:
	add_child(camera)

	player.camera = camera
	player.weapon = weapon
	player.inventory = inventory
	add_child(player)

	weapon.camera = camera
	weapon.inventory = inventory
	add_child(weapon)

	hud.weapon = weapon
	hud.inventory = inventory
	add_child(hud)
