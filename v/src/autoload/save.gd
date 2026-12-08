extends Node

const SAVE_PATH := "user://save_file.tres"

var data := SaveFile.new()


func _ready() -> void:
	data.changed.connect(write)

	if not FileAccess.file_exists(SAVE_PATH):
		return

	data = load(SAVE_PATH)


func write() -> void:
	ResourceSaver.save(data, SAVE_PATH)
