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
	dead.connect(
		func():
			stamina_minus.stop()
			stamina_plus.stop(),
	)

	stamina_minus.wait_time = 1
	stamina_plus.wait_time = 1

	stamina_minus.timeout.connect(
		func():
			stamina -= 1

			if stamina < 0:
				stamina = 0

				dmg()

			changed.emit(),
	)
	stamina_plus.timeout.connect(
		func():
			stamina += 1

			if stamina > 100:
				stamina = 100

				stamina_plus.stop()

			changed.emit(),
	)


func dmg(x: int = 1) -> void:
	armor -= x

	if armor < 0:
		hp += armor
		armor = 0

	if hp < 0:
		hp = 0

		dead.emit()

	changed.emit()


func heal(x: int) -> void:
	hp += x

	if hp > 100:
		hp = 100

		heal_timer.stop()

	changed.emit()


func restore_armor(x: int) -> void:
	armor += x

	if armor > 100:
		armor = 100

	changed.emit()
