extends Node

class_name Weapon

enum Type {
	PISTOL,
	RIFLE,
	SNIPER,
}

var slots: Array[weapon_file]

var hand := weapon_file.new()
var camera
var inventory: Inventory


func _ready() -> void:
	slots.resize(Weapon.Type.size())


func _input(e: InputEvent) -> void:
	if e is InputEventKey and e.pressed and not e.echo:
		if e.keycode >= KEY_1 and e.keycode <= KEY_1 + inventory.weapons.size() - 1:
			hand = inventory.select(e.keycode - KEY_1)
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
		if e.pressed:
			fire()
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_RIGHT:
		camera.aim_mode = e.pressed


func try_equip(weapon: weapon_file) -> bool:
	if inventory.has(weapon):
		return false

	equip(weapon)
	return true


func equip(weapon: weapon_file):
	for w: weapon_file in inventory.weapons:
		slots[w.type] = w

	inventory.append(weapon)
	hand = weapon


func unequip():
	hand = null


func switch(weapon: weapon_file):
	hand = weapon


func fire():
	print("fired")
