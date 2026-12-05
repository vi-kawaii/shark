extends Control

var weapon
var inventory

@onready var weapon_box := $MarginContainer/GridContainer/VBoxContainer2/VBoxContainer


func _ready():
	weapon.hand.changed.connect(update_hand)
	inventory.changed.connect(update_intentory)

	update_intentory()


func add_weapon(title: String) -> Label:
	var l = Label.new()
	l.text = title
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

	return l


func update_hand():
	for w in weapon_box.get_children():
		var clean_name = w.text.replace("[", "").replace("]", "")
		if clean_name == weapon.hand.name:
			w.text = "[{0}]".format([clean_name])
		else:
			w.text = clean_name


func update_intentory():
	for w: Label in weapon_box.get_children():
		w.queue_free()

	for w: String in inventory.weapons:
		var l := add_weapon(w)
		weapon_box.add_child(l)

	update_hand()
