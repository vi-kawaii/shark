extends CanvasLayer

class_name ui_control_panel

var vbox := VBoxContainer.new()

func _ready() -> void:
	vbox.mouse_filter = Control.MOUSE_FILTER_PASS
	vbox.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
	vbox.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	vbox.offset_right = -20.0 # небольшой отступ от правого края
	add_child(vbox)

	_add_button("Button", "One", _on_one_pressed)
	_add_button("Button2", "Two", _on_two_pressed)
	_add_button("Button3", "Three", _on_three_pressed)

func _add_button(node_name: String, button_text: String, callback: Callable) -> Button:
	var btn := Button.new()
	btn.name = node_name
	btn.text = button_text
	btn.pressed.connect(callback)
	vbox.add_child(btn)
	return btn

func _on_one_pressed() -> void:
	print("Нажата кнопка One")

func _on_two_pressed() -> void:
	print("Нажата кнопка Two")

func _on_three_pressed() -> void:
	print("Нажата кнопка Three")
