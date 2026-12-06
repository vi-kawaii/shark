extends Node

class_name Inventory

signal changed

var weapons: Array[weapon_file]

var i: int


func append(weapon: weapon_file):
	if weapons.has(weapon):
		return

	weapons.append(weapon)
	changed.emit()


func remove(weapon: weapon_file):
	weapons.erase(weapon)
	changed.emit()


func has(weapon: weapon_file) -> bool:
	return weapons.has(weapon)


func select(number: int):
	if number > weapons.size():
		return

	return weapons[number]


func next() -> weapon_file:
	i += 1
	wrapi_()
	return weapons[i]


func prev() -> weapon_file:
	i -= 1
	wrapi_()
	return weapons[i]


func wrapi_():
	i = wrapi(i, 0, weapons.size())
