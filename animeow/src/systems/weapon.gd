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
	if not hand or is_reloading or hand.ammo <= 0:
		return

	hand.ammo -= 1
	set_spent(get_spent() + 1)

	fired.emit()

	if hand.clip <= get_spent():
		reload()


func reload() -> void:
	if not hand or is_reloading or not get_spent() or hand.ammo <= get_in_clip():
		return

	is_reloading = true
	await get_tree().create_timer(hand.reload_time).timeout
	is_reloading = false
	set_spent(0)

	reload_finished.emit()


func get_spent() -> int:
	return spent_by_weapon.get(hand, 0)


func set_spent(spent: int) -> void:
	spent_by_weapon[hand] = spent


func get_reserve() -> int:
	return hand.ammo - get_in_clip()


func get_in_clip() -> int:
	var spent = get_spent()
	return mini(hand.clip - spent, hand.ammo)
