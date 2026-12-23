extends Character

class_name Npc


func _ready() -> void:
	stats.dead.connect(queue_free)
