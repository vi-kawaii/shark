extends Node2D

var sprite: Sprite2D
var _breathe_tween: Tween
var _base_pos := Vector2(976.0, 552.0)
var _bg_window: Window


func _ready() -> void:
	sprite = $Window/SpoutViewport/Sprite2D
	_base_pos = sprite.position

	_bg_window = $Window
	remove_child(_bg_window)
	get_tree().root.add_child.call_deferred(_bg_window)

	await get_tree().process_frame

	$TextureRect.texture = _bg_window.get_node("SpoutViewport").get_texture()
	$TextureRect.size = get_viewport_rect().size

	start_breathe(21.0, 1.5)


func start_breathe(offset_y: float = 21.0, half_duration: float = 1.5) -> void:
	stop_breathe()

	_breathe_tween = create_tween().set_loops()
	_breathe_tween.set_trans(Tween.TRANS_SINE)
	_breathe_tween.set_ease(Tween.EASE_IN_OUT)

	_breathe_tween.tween_property(sprite, "position:y", _base_pos.y + offset_y, half_duration)
	_breathe_tween.tween_property(sprite, "position:y", _base_pos.y, half_duration)


func stop_breathe() -> void:
	if _breathe_tween and _breathe_tween.is_valid():
		_breathe_tween.kill()

	if sprite:
		sprite.position = _base_pos


func _exit_tree() -> void:
	if is_instance_valid(_bg_window):
		_bg_window.queue_free()
