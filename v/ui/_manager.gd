extends Node

var preview := ui_preview.new()
var control_panel := ui_control_panel.new()

func _ready() -> void:
	add_child(preview)
	# Добавляем окно панели в корень дерева сцен, чтобы оно было независимым от главного окна
	get_tree().root.add_child.call_deferred(control_panel)

func _process(_delta: float) -> void:
	if (
		GlobalInput.is_global_key_pressed(KEY_CTRL)
		and GlobalInput.is_global_key_pressed(KEY_SHIFT)
		and GlobalInput.is_global_key_just_pressed(KEY_H)
	):
		control_panel.toggle_panel()

func _exit_tree() -> void:
	if is_instance_valid(control_panel):
		control_panel.queue_free()
