extends RigidBody3D

class_name Pickup

@export var weapon: WeaponFile


func _ready() -> void:
	$Area3D.body_entered.connect(body_entered)


func body_entered(body: Node3D) -> void:
	if not body is Player:
		return

	var player = body as Player

	if player.weapon.try_append(weapon):
		queue_free()
