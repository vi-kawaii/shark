extends VBoxContainer

class_name ui_control_panel

func _ready() -> void:
	size_flags_horizontal = Control.SIZE_SHRINK_END | Control.SIZE_EXPAND

	_add_button("Button", "One", _on_one_pressed)
	_add_button("Button2", "Two", _on_two_pressed)
	_add_button("Button3", "Three", _on_three_pressed)

func _add_button(node_name: String, button_text: String, callback: Callable) -> Button:
	var btn := Button.new()
	btn.name = node_name
	btn.text = button_text
	btn.pressed.connect(callback)
	add_child(btn)
	return btn

func _on_one_pressed() -> void:
	print("Нажата кнопка One")

func _on_two_pressed() -> void:
	print("Нажата кнопка Two")

func _on_three_pressed() -> void:
	print("Нажата кнопка Three")
