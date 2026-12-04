extends Node3D

@onready var first := preload("res://map/first.tscn").instantiate()

@onready var camera := preload("res://camera.tscn").instantiate()
@onready var player := preload("res://player.tscn").instantiate()
@onready var inventory := preload("res://inventory.tscn").instantiate()
@onready var weapon := preload("res://weapon.tscn").instantiate()

@onready var hud := preload("res://hud.tscn").instantiate()
@onready var environment := preload("res://environment.tscn").instantiate()


func _ready() -> void:
	weapon.inventory = inventory

	weapon.equip("1. Бита")
	weapon.equip("2. Пистолет")
	weapon.equip("3. Автомат")
	weapon.equip("4. Винтовка")
	weapon.equip("5. Граната")

	add_child(first)

	add_child(camera)
	player.camera = camera
	add_child(player)
	weapon.camera = camera
	add_child(weapon)

	hud.weapon = weapon
	hud.inventory = inventory
	add_child(hud)
	add_child(environment)
