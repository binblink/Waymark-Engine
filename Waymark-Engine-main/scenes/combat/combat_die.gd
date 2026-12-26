class_name CombatDie
extends BaseButton

## The die owns its animation. Only the settled value affects the game.
signal landed

const IVORY := preload("res://assets/combat/ivory.svg")
const DOTS := [[4], [0,8], [0,4,8], [0,2,6,8], [0,2,4,6,8], [0,2,3,5,6,8]]
@export var tilt := 0.0
var value := 1
var _face := 1
var _spin: Tween
var _hover: Tween

func _ready() -> void:
	pivot_offset = size / 2
	mouse_entered.connect(_highlight.bind(true))
	mouse_exited.connect(_highlight.bind(false))
	focus_entered.connect(queue_redraw)
	focus_exited.connect(queue_redraw)
	reset(5 if tilt < 0 else 3)


func reset(initial: int) -> void:
	if _spin:
		_spin.kill()
	_highlight(false)
	value = initial
	_face = initial
	rotation = tilt
	set_available(true)


func set_available(active: bool) -> void:
	disabled = not active
	focus_mode = FOCUS_ALL if active else FOCUS_NONE
	mouse_default_cursor_shape = CURSOR_POINTING_HAND if active else CURSOR_ARROW
	queue_redraw()


func roll() -> void:
	set_available(false)
	if _hover:
		_hover.kill()
	value = randi_range(1, 6)
	_spin = create_tween()
	_spin.tween_method(_tumble, 0.0, 1.0, 0.62)
	_spin.tween_property(self, "scale", Vector2.ONE, 0.17).from(Vector2(1.09, 0.92)).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_spin.tween_callback(landed.emit)


func _tumble(t: float) -> void:
	var eased := 1.0 - (1.0 - t) * (1.0 - t)
	rotation = tilt + signf(tilt) * TAU * eased
	var arc := sin(PI * t)
	scale = Vector2(1.0 + arc * 0.10, 1.0 + arc * 0.15 - absf(sin(eased * TAU * 2.0)) * 0.48)
	_face = (value + int(eased * 13.0)) % 6 + 1 if t < 0.92 else value
	queue_redraw()


func _highlight(on: bool) -> void:
	if disabled and on:
		return
	if _hover:
		_hover.kill()
	if on:
		_hover = create_tween()
		_hover.tween_property(self, "scale", Vector2.ONE * 1.08, 0.14)
	elif not _spin or not _spin.is_running():
		scale = Vector2.ONE
	queue_redraw()


func _draw() -> void:
	var unit := size.x / 100.0
	draw_set_transform(Vector2.ZERO, 0, Vector2.ONE * unit)
	for i in range(6, 0, -1):
		draw_circle(Vector2(50,58), 50 + i * 2, Color(0,0,0,0.07), true, -1, true)
	if not disabled and (is_hovered() or has_focus()):
		for i in 12:
			draw_circle(Vector2(50,50), 52 + i * 1.7, Color(1,0.72,0.29,0.055), true, -1, true)
	draw_texture_rect(IVORY, Rect2(0,0,100,100), false)
	for index: int in DOTS[_face - 1]:
		var p := Vector2(27 + (index % 3) * 23, 25 + floori(index / 3.0) * 22)
		var radius := 10.0 if _face == 1 else 7.3
		draw_circle(p + Vector2.DOWN, radius + 1.2, Color("fff3c9"), true, -1, true)
		draw_circle(p, radius + 0.5, Color("a97d46"), true, -1, true)
		draw_circle(p, radius, Color("21160e"), true, -1, true)
		draw_circle(p + Vector2(0,1.4), radius - 1.7, Color("8c2918" if _face == 1 else "413025"), true, -1, true)
