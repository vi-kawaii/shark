extends Node3D


func _ready():
	get_tree().set_auto_accept_quit(false)
	Loading.start(game)


func game():
	print("hi world, its shark 🦈")
	print("shark visits = ", Save.data.visits)

	Save.data.visits += 1


func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		Net.go_offline()
		Save.write()
		get_tree().quit()


func close_game():
	get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
