extends BaseButton

func _ready() -> void:
	position = Vector2(1350, 379)
	size = Vector2(100, 100)
	pivot_offset = size * 0.5
	mouse_default_cursor_shape = CURSOR_POINTING_HAND
	tooltip_text = "Tourner la page"
	mouse_entered.connect(queue_redraw)
	mouse_exited.connect(queue_redraw)
	focus_entered.connect(queue_redraw)
	focus_exited.connect(queue_redraw)
	button_down.connect(queue_redraw)
	button_up.connect(queue_redraw)
	var pulse := create_tween().set_loops().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	pulse.tween_property(self, "self_modulate:a", 0.74, 1.15)
	pulse.tween_property(self, "self_modulate:a", 1.0, 1.15)


func _draw() -> void:
	var lit := is_hovered() or has_focus()
	var factor := 0.93 if is_pressed() else (1.1 if lit else 1.0)
	draw_set_transform(size * 0.5, 0, Vector2.ONE * factor)
	var gold := Color("ffdb86")
	var red := Color("d5321d") if lit else Color("a31813")
	var points := PackedVector2Array([
		Vector2(-36,0), Vector2(-23,-8), Vector2(-14,-4), Vector2(6,-4),
		Vector2(-5,-25), Vector2(35,0), Vector2(-5,25), Vector2(6,4),
		Vector2(-14,4), Vector2(-23,8), Vector2(-36,0)])
	draw_polyline(points, Color("4a120b"), 5.0, true)
	draw_colored_polygon(points, red)
	draw_polyline(points, gold, 1.6, true)
	draw_line(Vector2(-24,0),Vector2(24,0),gold,1.3,true)
	draw_circle(Vector2(-23,0),3,gold)
	draw_polyline(PackedVector2Array([Vector2(5,-11),Vector2(23,0),Vector2(5,11)]),gold,1.4,true)
