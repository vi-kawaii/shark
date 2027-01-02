extends Node

class_name Weapon

signal changed
signal fired
signal reload_finished

@export var inventory: Inventory

var hand: WeaponFile

var firing: bool
var reloading: bool


func can_fire() -> bool:
	if not hand:
		return false

	if reloading:
		return false

	if firing:
		return false

	if hand.no_ammo:
		return false

	return true


func can_reload() -> bool:
	if not can_fire():
		return false

	if not hand.spent:
		return false

	if hand.no_reserve:
		return false

	return true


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
	reloading = false
	hand = weapon
	changed.emit()


func fire() -> void:
	if not can_fire():
		return

	hand.ammo -= 1
	hand.spent += 1

	fired.emit()

	if hand.clip_empty:
		reload()

		return

	firing = true
	await get_tree().create_timer(hand.fire_time).timeout
	firing = false


func reload() -> void:
	if not can_reload():
		return

	hand.spent = 0

	reloading = true
	await get_tree().create_timer(hand.reload_time).timeout
	reloading = false

	reload_finished.emit()
