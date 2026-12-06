extends Control

var weapon: Weapon
var inventory: Inventory

@onready var weapon_box := $MarginContainer/GridContainer/VBoxContainer2/VBoxContainer


func _ready():
	weapon.hand.changed.connect(update_hand)
	inventory.changed.connect(update_intentory)

	update_intentory()


func add_weapon(w: weapon_file) -> Label:
	var l = Label.new()
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

	l.text = w.name

	return l


func update_hand():
	for w in weapon_box.get_children():
		var clean_name = w.text.replace("[", "").replace("]", "")
		if clean_name == weapon.hand.name:
			w.text = "[{0}]".format([clean_name])
		else:
			w.text = clean_name


func update_intentory():
	var is_all_empty = weapon.slots.all(
		func(item):
			return item == null,
	)
	if is_all_empty:
		return

	for l: Label in weapon_box.get_children():
		l.queue_free()

	for w: weapon_file in weapon.slots:
		var l := add_weapon(w)
		weapon_box.add_child(l)

	update_hand()
