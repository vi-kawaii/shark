extends Node2D

class_name ui_preview

var sprite: Sprite2D
var _breathe_tween: Tween
var _base_pos := Vector2(976.0, 552.0)

func _ready() -> void:
	var viewport := SpoutViewport.new()
	viewport.name = "SpoutViewport"
	viewport.sender_name = "v"
	viewport.transparent_bg = true
	viewport.size = Vector2i(2000, 2000)
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(viewport)

	sprite = Sprite2D.new()
	sprite.name = "Sprite2D"
	sprite.position = _base_pos
	sprite.texture = load("res://assets/avatar.png")
	viewport.add_child(sprite)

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
