extends Node

class_name Weapon

signal changed

var slots: Dictionary

var hand: WeaponFile
var camera: Camera
var inventory: Inventory


func _ready() -> void:
	for type: WeaponFile.Type in WeaponFile.Type.values():
		slots[type] = null


func _input(e: InputEvent) -> void:
	if e is InputEventKey and e.pressed and not e.echo:
		if e.keycode >= KEY_1 and e.keycode <= KEY_1 + inventory.weapons.size() - 1:
			hand = inventory.select(e.keycode - KEY_1)
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
		if e.pressed:
			fire()
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_RIGHT:
		camera.aim_mode = e.pressed


func try_equip(weapon: WeaponFile) -> bool:
	if inventory.has(weapon):
		return false

	equip(weapon)
	return true


func equip(weapon: WeaponFile):
	inventory.append(weapon)

	for w: WeaponFile in inventory.weapons:
		slots[w.type] = w

	print(slots)

	hand = weapon

	changed.emit()
	inventory.changed.emit()


func unequip():
	hand = null
	changed.emit()


func switch(weapon: WeaponFile):
	hand = weapon
	changed.emit()


func fire():
	if not hand:
		return

	print("fired")
