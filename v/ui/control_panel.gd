extends Window
class_name ui_control_panel

var vbox := VBoxContainer.new()

func _ready() -> void:
	# Настройки самостоятельного окна (появляется на панели задач, когда visible = true)
	title = "Control Panel"
	size = Vector2i(260, 220)
	transient = false # Обязательно false, чтобы окно имело свою иконку на панели задач
	unresizable = false
	visible = false # Изначально скрыто (и на панели задач его нет)

	# При нажатии на крестик (X) самого окна — просто прячем его, а не закрываем всё приложение
	close_requested.connect(hide)

	# Фон панели (чтобы окно не было прозрачным/чёрным)
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 16)
	margin.add_theme_constant_override("margin_right", 16)
	margin.add_theme_constant_override("margin_top", 16)
	margin.add_theme_constant_override("margin_bottom", 16)
	panel.add_child(margin)

	# Контейнер с кнопками
	vbox.mouse_filter = Control.MOUSE_FILTER_PASS
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	margin.add_child(vbox)

	_add_button("Button", "One", _on_one_pressed)
	_add_button("Button2", "Two", _on_two_pressed)
	_add_button("Button3", "Three", _on_three_pressed)

func toggle_panel() -> void:
	if visible:
		hide()
	else:
		# 1. Временно включаем поверх всех окон, чтобы пробить фокус поверх OBS/игр
		always_on_top = true
		popup_centered()
		grab_focus()

		# 2. Ждём 1 кадр, пока ОС отрисует окно на переднем плане, и снимаем закрепление
		await get_tree().process_frame
		always_on_top = false

func _add_button(node_name: String, button_text: String, callback: Callable) -> Button:
	var btn := Button.new()
	btn.name = node_name
	btn.text = button_text
	btn.custom_minimum_size = Vector2(0, 36)
	btn.pressed.connect(callback)
	vbox.add_child(btn)
	return btn

func _on_one_pressed() -> void:
	print("Нажата кнопка One")

func _on_two_pressed() -> void:
	print("Нажата кнопка Two")

func _on_three_pressed() -> void:
	print("Нажата кнопка Three")
