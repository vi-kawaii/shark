extends Control

var weapon: Weapon
var inventory: Inventory

@onready var weapon_box := $MarginContainer/GridContainer/VBoxContainer2/VBoxContainer


func _ready():
	weapon.changed.connect(update_weapon)
	inventory.changed.connect(update_inventory)

	update_inventory()


func add_weapon(w: WeaponFile) -> Label:
	var l = Label.new()
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

	if not w:
		l.text = "пусто"
	else:
		l.text = w.name

	return l


func update_weapon():
	if not weapon.hand:
		return

	for w in weapon_box.get_children():
		var clean_name = w.text.replace("[", "").replace("]", "")
		if clean_name == weapon.hand.name:
			w.text = "[{0}]".format([clean_name])
		else:
			w.text = clean_name


func update_inventory():
	for l: Label in weapon_box.get_children():
		l.queue_free()

	for w: WeaponFile in weapon.slots.values():
		var l := add_weapon(w)
		weapon_box.add_child(l)

	update_weapon()
