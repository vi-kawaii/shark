extends Control

class_name Hud

@export var weapon: Weapon
@export var inventory: Inventory

@onready var weapon_box := $MarginContainer/GridContainer/VBoxContainer2/VBoxContainer
@onready var ammo_label := $MarginContainer/GridContainer/VBoxContainer2/Label2


func _ready() -> void:
	inventory.changed.connect(update_inventory)
	weapon.changed.connect(update_weapon)
	weapon.fired.connect(update_ammo)
	weapon.reload_finished.connect(update_ammo)

	update_inventory()
	update_weapon()
	update_ammo()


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
	if not is_instance_valid(weapon.hand):
		ammo_label.text = ""
		return

	var ammo: int = weapon.hand.ammo
	var clip: int = weapon.hand.clip

	if ammo <= 0 or clip <= 0:
		ammo_label.text = "{}/{}".format([0, 0], "{}")
		return

	var spent: int = weapon.spent_by_weapon.get(weapon.hand, 0)
	var in_clip: int = mini(clip - spent, ammo)
	var reserve: int = ammo - in_clip

	ammo_label.text = "{}/{}".format([reserve, in_clip], "{}")
