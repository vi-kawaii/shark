extends Node
class_name Weapon

signal changed
signal fired

var hand: WeaponFile

@export var camera: Camera
@export var inventory: Inventory


func _input(e: InputEvent) -> void:
	if e is InputEventKey and e.pressed and not e.echo:
		if e.keycode >= KEY_1 and e.keycode <= KEY_9:
			var selected := inventory.select(e.keycode - KEY_1)
			if selected != null:
				switch(selected)
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
		if e.pressed:
			fire()
	elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_RIGHT:
		camera.aim_mode = e.pressed


func try_append(weapon: WeaponFile) -> bool:
	if inventory.has(weapon):
		return false

	append(weapon)
	return true


func append(weapon: WeaponFile) -> void:
	inventory.append(weapon)

	if hand == null:
		equip(weapon)


func equip(weapon: WeaponFile) -> void:
	hand = weapon
	inventory.append(weapon)
	inventory.i = inventory.get_weapons().find(weapon)
	changed.emit()


func unequip() -> void:
	hand = null
	changed.emit()


func switch(weapon: WeaponFile) -> void:
	hand = weapon
	changed.emit()


func fire() -> void:
	if not hand:
		return

	hand.ammo -= 1
	hand.ammo = max(0, hand.ammo)

	fired.emit()
