class_name PageFlipPanel
extends SubViewportContainer

## Self-contained, optional page-turn effect. Wraps whatever content is
## placed under get_content_root() in a SubViewport, then animates THIS
## container (not the content) to simulate the page rotating around its
## vertical spine edge. Content is swapped at the mid-animation point,
## when the panel is edge-on and effectively invisible, so there's no
## visible pop.
##
## Fully optional: set enabled = false (or leave it) and flip() becomes a
## plain passthrough — callers never need to branch on whether the effect
## is active. Everything about the *look* of the flip lives in
## _apply_progress() below; upgrading to a real curl/shader later only
## means replacing this one function.
##
## Uses signal .connect() rather than chained `await`s to sequence the
## midpoint swap and completion — `await tween.finished` was observed to
## never resolve in this node's context (reproducible even in isolation,
## while a plain .connect() on the same signal fires reliably), so this
## sidesteps that rather than depending on it.

signal flip_finished()

@export var enabled := true
@export var duration := 0.45
@export_range(0.0, 1.0) var shade_amount := 0.45

@onready var _viewport: SubViewport = $Viewport
@onready var _content_root: Control = $Viewport/ContentRoot

var _tween: Tween
var _flip_generation := 0
var _pre_flip_mouse_filter: MouseFilter = MOUSE_FILTER_STOP


func _ready() -> void:
	pivot_offset = size * 0.5
	resized.connect(func() -> void: pivot_offset = size * 0.5)


func get_content_root() -> Control:
	return _content_root


## Plays the flip and calls on_midpoint when the content underneath
## should be swapped. Safe to call even if enabled is false or an
## animation is already in progress — a new call always wins; any
## in-flight flip's pending callbacks detect they've been superseded
## (via _flip_generation) and quietly no-op instead of firing late.
func flip(on_midpoint: Callable) -> void:
	_flip_generation += 1
	var my_generation := _flip_generation

	if _tween:
		_tween.kill()

	if not enabled:
		# Always leave the panel in a neutral, fully-visible state — this
		# matters if enabled is toggled off while a previous flip was
		# still mid-animation (or got superseded), not just on a clean start.
		scale.x = 1.0
		modulate = Color.WHITE
		mouse_filter = _pre_flip_mouse_filter
		on_midpoint.call()
		flip_finished.emit()
		return

	_pre_flip_mouse_filter = mouse_filter
	mouse_filter = MOUSE_FILTER_IGNORE

	_tween = create_tween()
	_tween.tween_method(_apply_progress, 0.0, 1.0, duration)
	_tween.finished.connect(_on_tween_finished.bind(my_generation))

	get_tree().create_timer(duration * 0.5).timeout.connect(
		_on_midpoint_reached.bind(my_generation, on_midpoint)
	)


func _on_midpoint_reached(my_generation: int, on_midpoint: Callable) -> void:
	if my_generation != _flip_generation:
		return
	on_midpoint.call()


func _on_tween_finished(my_generation: int) -> void:
	if my_generation != _flip_generation:
		return
	scale.x = 1.0
	modulate = Color.WHITE
	mouse_filter = _pre_flip_mouse_filter
	flip_finished.emit()


func _apply_progress(progress: float) -> void:
	var angle := progress * PI
	scale.x = absf(cos(angle))
	var shade: float = 1.0 - shade_amount * sin(angle)
	modulate = Color(shade, shade, shade, 1.0)
