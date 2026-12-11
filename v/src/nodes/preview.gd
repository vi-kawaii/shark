extends Node2D

@onready var bg_window: Window = $Window
@onready var sprite: Sprite2D = $Window/SpoutViewport/Sprite2D
@onready var base_pos: Vector2 = sprite.position


func _ready() -> void:
	bg_window.reparent.call_deferred(get_tree().root)
	tree_exiting.connect(bg_window.queue_free)

	await get_tree().process_frame
	bg_window.position = Vector2i(-10000, -10000)

	$TextureRect.texture = bg_window.get_node("SpoutViewport").get_texture()
	$TextureRect.size = get_viewport_rect().size

	var t := create_tween().set_loops().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	t.tween_property(sprite, "position:y", base_pos.y + 21.0, 1.5)
	t.tween_property(sprite, "position:y", base_pos.y, 1.5)
