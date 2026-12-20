extends RefCounted

class_name Stats

signal dead
signal stamina_decremented

const MIN := 0
const MAX := 100

var health := MAX
var armor := MAX
var stamina := MAX

var stamina_timer := Timer.new()


func _init() -> void:
	stamina_timer.wait_time = 1
	stamina_timer.timeout.connect(restore_stamina)

	stamina_decremented.connect(on_stamina_decremented)


func on_stamina_decremented() -> void:
	stamina_timer.start()


func take_damage(amount: int = 1) -> void:
	var total := armor + health

	if total - amount <= 0:
		health = 0
		armor = 0

		dead.emit()

		return

	if total - amount > health:
		armor = 100 - amount

		return

	if total - amount < health:
		health = 200 - amount
		armor = 0

		return


func decrement_stamina() -> void:
	stamina -= 1
	stamina_decremented.emit()

	if stamina < 0:
		stamina = 0

		take_damage()


func heal(amount: int) -> void:
	health += amount

	if health > 100:
		health = 100


func restore_stamina() -> void:
	stamina += 1

	if stamina > 100:
		stamina = 100


func restore_armor(amount: int) -> void:
	armor += amount

	if armor > 100:
		armor = 100
