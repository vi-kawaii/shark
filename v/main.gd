extends Node

var is_hidden: bool

func _ready():
	get_tree().set_auto_accept_quit(false)
	game()

func _process(_delta: float) -> void:
	if GlobalInput.is_global_key_pressed(KEY_CTRL) and GlobalInput.is_global_key_just_pressed(KEY_H):
		toggle_tray_window()

func toggle_tray_window() -> void:
	is_hidden = !is_hidden
	if is_hidden:
		NativeTray.hide_window()
	else:
		NativeTray.show_window()
		# Дополнительно возвращаем фокус окну Godot
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		get_window().grab_focus()

func game():
	print("hi world, its shark 🦈")
	print("shark visits = ", save.local.data.visits)

	save.local.data.visits += 1

	var icon = preload("res://assets/avatar.png").get_image()

	NativeTray.init_tray("My Game", icon)
	NativeTray.hide_window()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save.local.write()
		get_tree().quit()

func close_game():
	get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)

# im not gonna do stupid 2d animation because its so hard and why
# maybe better make some pixel cute thingie
# maybe also with some cute 8 bit sounds
# like in windows xp and older vibes
# just like i made in web but in godot
# basically just simple images, simple moving, and sounds

#var d_sum = 0
#const d_speed = 4
#const amplitude = 12
#
#func _ready():
#	pass
#
#func _process(d):
#	d_sum += d
#	position.y = ((sin(d_sum) * d_speed) ** 0.5) * amplitude
