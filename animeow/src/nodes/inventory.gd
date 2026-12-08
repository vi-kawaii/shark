extends Node
class_name Inventory

signal changed

var slots: Dictionary = { }
var i: int = 0


func _init() -> void:
	for type: WeaponFile.Type in WeaponFile.Type.values():
		slots[type] = null


func append(weapon: WeaponFile) -> void:
	if slots.get(weapon.type) == weapon:
		return

	slots[weapon.type] = weapon
	changed.emit()


func remove(weapon: WeaponFile) -> void:
	if slots.get(weapon.type) == weapon:
		slots[weapon.type] = null
		changed.emit()


func has(weapon: WeaponFile) -> bool:
	return slots.values().has(weapon)


func select(number: int) -> WeaponFile:
	var types := WeaponFile.Type.values()
	if number < 0 or number >= types.size():
		return null

	var selected: WeaponFile = slots[types[number]]
	if selected == null:
		return null

	var active := get_weapons()
	i = active.find(selected)
	return selected


func get_weapons() -> Array[WeaponFile]:
	var result: Array[WeaponFile] = []
	for type: WeaponFile.Type in WeaponFile.Type.values():
		if slots[type] != null:
			result.append(slots[type])
	return result


func next() -> WeaponFile:
	var list := get_weapons()
	if list.is_empty():
		return null

	i = wrapi(i + 1, 0, list.size())
	return list[i]


func prev() -> WeaponFile:
	var list := get_weapons()
	if list.is_empty():
		return null

	i = wrapi(i - 1, 0, list.size())
	return list[i]
