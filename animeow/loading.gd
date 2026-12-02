extends CanvasLayer

var pathes: Array[String]
var files: Array[Resource]

var is_loading := false
var is_transitioning := false

var after_load_code: Callable

var progress := 0.0
var target_progress := 0.0
var current_progress := 0.0

var i: int

func append_array(path: Array[String]) -> Array[int]:
	pathes.append_array(path)

	var idxs: Array[int]
	for x in path.size():
		i += 1
		idxs.append(i)

	return idxs

func start(callback: Callable) -> void:
	after_load_code = callback
	is_loading = true

	for p in pathes:
		ResourceLoader.load_threaded_request(p)

	target_progress = 0.0
	current_progress = 0.0
	is_transitioning = false

	$ColorRect/Control/ProgressBar.value = 0.0
	$ColorRect/Control.modulate.a = 1.0
	$ColorRect.modulate.a = 1.0

	show()

func _process(delta: float) -> void:
	if not is_loading:
		return

	if not is_transitioning:
		for p in pathes:
			if ResourceLoader.load_threaded_get_status(p) == ResourceLoader.THREAD_LOAD_LOADED:
				var resource := ResourceLoader.load_threaded_get(p)
				if not files.has(resource):
					files.append(resource)

		progress = float(files.size()) / pathes.size()
		target_progress = progress

		current_progress = lerpf(
			current_progress,
			target_progress,
			minf(5.0 * delta, 1.0)
		)

		$ColorRect/Control/ProgressBar.value = current_progress

		if files.size() == pathes.size():
			is_transitioning = true
			current_progress = 1.0

			await create_tween().tween_property($ColorRect/Control/ProgressBar, "value", 1.0, 0.5).finished
			await create_tween().tween_property($ColorRect/Control, "modulate:a", 0.0, 1.0).finished
			await create_tween().tween_property($ColorRect, "modulate:a", 0.0, 1.0).finished

			is_loading = false
			is_transitioning = false

			pathes.clear()
			files.clear()

			hide()
			after_load_code.call()

func _ready() -> void:
	layer = 100
	hide()
