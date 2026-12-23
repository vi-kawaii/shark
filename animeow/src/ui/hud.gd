extends Control

class_name Hud

@export var weapon: Weapon
@export var inventory: Inventory
@export var stats: Stats

@onready var weapon_box := $MarginContainer/GridContainer/VBoxContainer2/VBoxContainer
@onready var ammo_label := $MarginContainer/GridContainer/VBoxContainer2/Label2
@onready var hp_label := $MarginContainer/GridContainer/VBoxContainer/Label
@onready var armor_label := $MarginContainer/GridContainer/VBoxContainer/Label2


func _ready() -> void:
	inventory.changed.connect(update_inventory)
	weapon.changed.connect(update_weapon)
	weapon.fired.connect(update_ammo)
	weapon.reload_finished.connect(update_ammo)
	stats.changed.connect(update_stats)

	update_inventory()
	update_weapon()
	update_ammo()
	update_stats()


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

	update_ammo()


func update_inventory() -> void:
	for l: Label in weapon_box.get_children():
		weapon_box.remove_child(l)
		l.queue_free()

	for w: WeaponFile in inventory.slots.values():
		var l := add_weapon(w)
		weapon_box.add_child(l)

	update_weapon()
	update_ammo()


func update_ammo() -> void:
	if not weapon.hand:
		ammo_label.text = ""
		return

	ammo_label.text = "{0}/{1}".format([weapon.hand.reserve, weapon.hand.in_clip])


func update_stats() -> void:
	hp_label.text = "Здоровье: {0}".format([stats.hp])
	armor_label.text = "Броня: {0}".format([stats.armor])
