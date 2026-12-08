extends Control

class_name Hud

@export var weapon: Weapon
@export var inventory: Inventory

@onready var weapon_box := $MarginContainer/GridContainer/VBoxContainer2/VBoxContainer


func _ready() -> void:
	inventory.changed.connect(update_inventory)
	weapon.changed.connect(update_weapon)

	update_inventory()


func add_weapon(w: WeaponFile) -> Label:
	var l := Label.new()
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

	if not w:
		l.text = "empty"
	else:
		l.text = w.name

	return l


func update_weapon() -> void:
	var hand_name: String = ""
	if is_instance_valid(weapon.hand):
		hand_name = weapon.hand.name

	for w: Label in weapon_box.get_children():
		var clean_name := w.text.replace("[", "").replace("]", "")

		if clean_name == hand_name:
			w.text = "[{0}]".format([clean_name])
		else:
			w.text = clean_name


func update_inventory() -> void:
	for l: Label in weapon_box.get_children():
		weapon_box.remove_child(l)
		l.queue_free()

	for w: WeaponFile in inventory.slots.values():
		var l := add_weapon(w)
		weapon_box.add_child(l)

	update_weapon()
