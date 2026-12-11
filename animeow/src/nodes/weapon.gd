extends Node
class_name Weapon

signal changed
signal fired
signal reload_finished

var hand: WeaponFile

var is_reloading := false
var spent_by_weapon: Dictionary = { }

@export var camera: Camera
@export var inventory: Inventory


func _input(e: InputEvent) -> void:
	if e is InputEventKey and e.pressed and not e.echo:
		if e.keycode >= KEY_1 and e.keycode <= KEY_9:
			var selected := inventory.select(e.keycode - KEY_1)
			if selected != null:
				switch(selected)
		elif e.keycode == KEY_R:
			reload()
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
	is_reloading = false
	hand = weapon
	changed.emit()


func fire() -> void:
	if not hand or is_reloading:
		return

	if hand.ammo <= 0:
		return

	hand.ammo -= 1
	var spent: int = spent_by_weapon.get(hand, 0) + 1
	spent_by_weapon[hand] = spent
	fired.emit()

	if spent >= hand.clip and hand.ammo > 0:
		reload()


func reload() -> void:
	if not hand or is_reloading:
		return

	var spent: int = spent_by_weapon.get(hand, 0)
	var in_clip: int = hand.clip - spent

	if spent == 0 or hand.ammo <= in_clip:
		return

	is_reloading = true
	var current_hand = hand
	await get_tree().create_timer(hand.reload_time).timeout

	if hand == current_hand:
		spent_by_weapon[current_hand] = 0

	is_reloading = false
	reload_finished.emit()
