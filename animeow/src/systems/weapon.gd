extends Node
class_name Weapon

signal changed
signal fired
signal reload_finished

var hand: WeaponFile

var reloading := false

@export var inventory: Inventory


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


func fire(aim_context: AimContext) -> void:
	if not hand:
		return

	if reloading:
		return

	if hand.no_ammo:
		return

	hand.ammo -= 1
	hand.spent += 1

	fired.emit()

	if hand.clip_empty:
		reload()

	print(aim_context)


func reload() -> void:
	if not hand:
		return

	if reloading:
		return

	if hand.no_ammo:
		return

	if not hand.spent:
		return

	if hand.no_reserve:
		return

	hand.spent = 0

	reloading = true
	await get_tree().create_timer(hand.reload_time).timeout
	reloading = false

	reload_finished.emit()
