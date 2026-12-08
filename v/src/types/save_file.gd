extends Resource

class_name SaveFile

@export var visits: int:
	set(value):
		visits = value
		changed.emit()
