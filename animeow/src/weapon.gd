extends Node

class_name Weapon

var hand := weapon_file.new()
var camera
var inventory: Inventory


func _input(e: InputEvent) -> void:
	if e is InputEventKey and e.pressed and not e.echo:
		if e.keycode >= KEY_1 and e.keycode <= KEY_5:
			hand.name = inventory.select(e.keycode - KEY_1)
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
		if e.pressed:
			fire()
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_RIGHT:
		camera.aim_mode = e.pressed


func try_equip(weapon: String) -> bool:
	if inventory.has(weapon):
		return false

	equip(weapon)
	return true


func equip(weapon: String):
	inventory.append(weapon)
	hand.name = weapon


func unequip():
	hand = null


func switch(weapon: weapon_file):
	hand = weapon


func fire():
	print("fired")
