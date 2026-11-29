extends Node2D
class_name ui_preview

var sprite: Sprite2D
var _breathe_tween: Tween
var _base_pos := Vector2(976.0, 552.0)
var _bg_window: Window

func _ready() -> void:
	# 1. Создаём фоновое окно для непрерывного рендера Spout
	_bg_window = Window.new()
	_bg_window.name = "SpoutBackgroundWindow"
	_bg_window.borderless = true
	_bg_window.unfocusable = true
	_bg_window.transient = false
	_bg_window.size = Vector2i(64, 64)
	_bg_window.position = Vector2i(-10000, -10000)

	# Флаги до добавления в дерево (без FLAG_POPUP, чтобы Windows не возвращала окно на экран)
	_bg_window.set_flag(Window.FLAG_BORDERLESS, true)
	_bg_window.set_flag(Window.FLAG_NO_FOCUS, true)

	# Добавляем в корень дерева сцен
	get_tree().root.add_child.call_deferred(_bg_window)

	# 2. Создаём SpoutViewport внутри фонового окна
	var viewport := SpoutViewport.new()
	viewport.name = "SpoutViewport"
	viewport.sender_name = "v"
	viewport.transparent_bg = true
	viewport.size = Vector2i(2000, 2000)
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	_bg_window.add_child(viewport)

	# 3. Создаём спрайт внутри SpoutViewport
	sprite = Sprite2D.new()
	sprite.name = "Sprite2D"
	sprite.position = _base_pos
	sprite.texture = load("res://assets/avatar.png")
	viewport.add_child(sprite)

	# 4. Ждём 1 кадр инициализации окна, принудительно уводим его за экран и подключаем превью
	await get_tree().process_frame
	_bg_window.position = Vector2i(-10000, -10000)

	var preview := TextureRect.new()
	preview.texture = viewport.get_texture()
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	preview.size = get_viewport_rect().size
	add_child(preview)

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
