extends Node

class_name Stats

signal dead
signal changed

var hp := 100
var heal_timer := Timer.new()

var armor := 100

var stamina := 100
var stamina_plus := Timer.new()
var stamina_minus := Timer.new()


func _init() -> void:
	stamina_minus.wait_time = 1
	stamina_plus.wait_time = 1

	dead.connect(
		func():
			stamina_minus.stop()
			stamina_plus.stop(),
	)

	stamina_minus.timeout.connect(
		func():
			stamina -= 1
			changed.emit()

			if stamina < 0:
				dmg()
				stamina = 0,
	)
	stamina_plus.timeout.connect(
		func():
			stamina += 1
			changed.emit()

			if stamina > 100:
				stamina_plus.stop()
				stamina = 100,
	)


func dmg(x: int = 1) -> void:
	armor -= x
	changed.emit()

	if armor < 0:
		hp += armor
		armor = 0

	if hp < 0:
		dead.emit()
		hp = 0


func heal(x: int) -> void:
	hp += x
	changed.emit()

	if hp > 100:
		heal_timer.stop()
		hp = 100


func restore_armor(x: int) -> void:
	armor += x
	changed.emit()

	if armor > 100:
		armor = 100
