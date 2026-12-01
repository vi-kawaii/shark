extends Window

func _ready() -> void:
	visible = false

	close_requested.connect(hide)

	_add_button("Button", "One", _on_one_pressed)
	_add_button("Button2", "Two", _on_two_pressed)
	_add_button("Button3", "Three", _on_three_pressed)

func _process(_delta: float) -> void:
	if (
		GlobalInput.is_global_key_pressed(KEY_CTRL)
		and GlobalInput.is_global_key_pressed(KEY_SHIFT)
		and GlobalInput.is_global_key_just_pressed(KEY_H)
	):
		toggle_panel()

func toggle_panel() -> void:
	if visible:
		hide()
	else:
		transient = false
		always_on_top = true

		var screen_rect := DisplayServer.screen_get_usable_rect(DisplayServer.window_get_current_screen(get_window_id()))
		@warning_ignore("integer_division")
		position = screen_rect.position + (screen_rect.size - size) / 2

		show()
		grab_focus()

		await get_tree().process_frame
		always_on_top = false

func _add_button(node_name: String, button_text: String, callback: Callable) -> Button:
	var btn := Button.new()
	btn.name = node_name
	btn.text = button_text
	btn.custom_minimum_size = Vector2(0, 36)
	btn.pressed.connect(callback)
	$Panel/MarginContainer/VBoxContainer.add_child(btn)
	return btn

func _on_one_pressed() -> void:
	print("Нажата кнопка One")

func _on_two_pressed() -> void:
	print("Нажата кнопка Two")

func _on_three_pressed() -> void:
	print("Нажата кнопка Three")
