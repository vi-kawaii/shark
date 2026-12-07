extends Node

class_name Inventory

signal changed

var weapons: Array[WeaponFile]

var i: int


func append(weapon: WeaponFile):
	if weapons.has(weapon):
		return

	weapons.append(weapon)
	changed.emit()


func remove(weapon: WeaponFile):
	weapons.erase(weapon)
	changed.emit()


func has(weapon: WeaponFile) -> bool:
	return weapons.has(weapon)


func select(number: int):
	if number > weapons.size():
		return

	return weapons[number]


func next() -> WeaponFile:
	i += 1
	wrapi_()
	return weapons[i]


func prev() -> WeaponFile:
	i -= 1
	wrapi_()
	return weapons[i]


func wrapi_():
	i = wrapi(i, 0, weapons.size())
