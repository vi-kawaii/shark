extends Control

class_name Overhead

@onready var stats: Stats = owner.stats

@onready var hp_label := $VBoxContainer/Label
@onready var armor_label := $VBoxContainer/Label2


func _ready() -> void:
	stats.changed.connect(update_stats)

	update_stats()


func update_stats() -> void:
	hp_label.text = "Здоровье: {0}".format([stats.hp])
	armor_label.text = "Броня: {0}".format([stats.armor])
