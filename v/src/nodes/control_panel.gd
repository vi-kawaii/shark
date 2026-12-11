extends Window


func _ready() -> void:
	visible = false
	close_requested.connect(hide)


func _process(_delta: float) -> void:
	if GlobalInput.is_global_key_pressed(KEY_CTRL):
		if GlobalInput.is_global_key_pressed(KEY_SHIFT):
			if GlobalInput.is_global_key_just_pressed(KEY_H):
				toggle_panel()


func toggle_panel() -> void:
	if visible:
		hide()
		return

	transient = false
	always_on_top = true

	var ds := DisplayServer
	var screen_rect := ds.screen_get_usable_rect(ds.window_get_current_screen(get_window_id()))
	@warning_ignore("integer_division")
	position = screen_rect.position + (screen_rect.size - size) / 2

	show()
	grab_focus()

	await get_tree().process_frame
	always_on_top = false
