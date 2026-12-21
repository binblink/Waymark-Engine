class_name PageChoice
extends Button

func configure(title: String, font: Font) -> void:
	text = title
	custom_minimum_size.y = 68
	size_flags_horizontal = SIZE_EXPAND_FILL
	autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	mouse_default_cursor_shape = CURSOR_POINTING_HAND
	add_theme_font_override("font",font)
	add_theme_font_size_override("font_size",26)
	for state in ["normal","focus","hover","pressed","hover_pressed"]:
		var panel := StyleBoxFlat.new()
		panel.set_content_margin_all(11)
		panel.content_margin_left = 44
		panel.content_margin_right = 44
		panel.set_corner_radius_all(4)
		panel.set_border_width_all(2)
		panel.border_color = Color("9b692b")
		panel.bg_color = Color("144541" if state == "normal" else "76311e")
		panel.shadow_color = Color("4b2b144d")
		panel.shadow_size = 3
		panel.shadow_offset = Vector2(0,3)
		add_theme_stylebox_override(state,panel)
	for key in ["font_color","font_hover_color","font_focus_color","font_pressed_color","font_hover_pressed_color"]:
		add_theme_color_override(key, Color("fff0c8"))


func _draw() -> void:
	var gold := Color("dfbb75")
	draw_rect(Rect2(Vector2(6,6),size-Vector2(12,12)),Color(gold,0.68),false,1.2,true)
	for side in [-1,1]:
		var p := Vector2(25 if side < 0 else size.x-25,size.y*0.5)
		draw_colored_polygon(PackedVector2Array([p+Vector2(-5,0),p+Vector2(0,-9),p+Vector2(5,0),p+Vector2(0,9)]),gold)
		draw_circle(p,2,Color("412819"))
