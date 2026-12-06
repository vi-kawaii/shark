extends Node3D

class_name Pickup

@export var weapon: weapon_file


func _ready() -> void:
	$Area3D.body_entered.connect(body_entered)


func body_entered(body: Node3D) -> void:
	if not body is Player:
		return

	if body.weapon.try_equip(weapon.name):
		queue_free()
