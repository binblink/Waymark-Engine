class_name PageChoice
extends Button

var skull := false

func configure(title: String, font: Font) -> void:
	var lines := title.split("\n",true,1)
	skull = lines[0].begins_with("[skull]")
	text = lines[0].trim_prefix("[skull]")
	custom_minimum_size.y = 82 if lines.size() > 1 else 68
	size_flags_horizontal = SIZE_EXPAND_FILL
	autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	mouse_default_cursor_shape = CURSOR_POINTING_HAND
	add_theme_font_override("font",font)
	add_theme_font_size_override("font_size",26)
	for state in ["normal","focus","hover","pressed","hover_pressed"]:
		var panel := StyleBoxFlat.new()
		panel.set_content_margin_all(11)
		if lines.size() > 1:
			panel.content_margin_bottom = 36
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
	if lines.size() > 1:
		var hint := Label.new()
		hint.name = "Hint"
		hint.text = lines[1]
		hint.mouse_filter = MOUSE_FILTER_IGNORE
		hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hint.add_theme_font_override("font",font)
		hint.add_theme_font_size_override("font_size",19)
		hint.add_theme_color_override("font_color",Color("f1ce89"))
		add_child(hint)
		hint.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		hint.offset_left = 34
		hint.offset_right = -34
		hint.offset_top = -37
		hint.offset_bottom = -10
		accessibility_description = hint.text


func fit_reading(width: float, count: int, level: int) -> int:
	var point := (26 if count == 1 else 24) + 3*level
	add_theme_font_size_override("font_size",point)
	var font := get_theme_font("font")
	var margin := 5 if count >= 4 else 10
	var inset := 45 if skull else (30 if level > 0 else 44)
	var bottom := margin
	var hint := get_node_or_null("Hint") as Label
	if hint:
		var small := 19 + 3*level
		hint.add_theme_font_size_override("font_size",small)
		hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		hint.offset_left = 22
		hint.offset_right = -22
		var h := ceili(font.get_multiline_string_size(hint.text,HORIZONTAL_ALIGNMENT_CENTER,width-44,small).y)+3
		hint.offset_bottom = -8
		hint.offset_top = -8-h
		bottom = h+8
	for state in ["normal","focus","hover","pressed","hover_pressed"]:
		var box := get_theme_stylebox(state)
		box.content_margin_left = inset
		box.content_margin_right = inset
		box.content_margin_top = margin
		box.content_margin_bottom = bottom
	var text_height := ceili(font.get_multiline_string_size(text,HORIZONTAL_ALIGNMENT_CENTER,width-2*inset,point).y)
	var h := maxi(58 if count >= 4 else 68,text_height+margin+bottom+4)
	custom_minimum_size.y = h
	return h


func _draw() -> void:
	var gold := Color("dfbb75")
	draw_rect(Rect2(Vector2(6,6),size-Vector2(12,12)),Color(gold,0.68),false,1.2,true)
	var inset := minf(25.0,get_theme_stylebox("normal").content_margin_left-12.0)
	for side in [-1,1]:
		var p := Vector2(inset if side < 0 else size.x-inset,size.y*0.5)
		if skull and side<0:
			var ink := Color("382014")
			draw_circle(p+Vector2.UP*3,11,gold,true,-1,true)
			draw_rect(Rect2(p+Vector2(-7,1),Vector2(14,11)),gold)
			for x in [-4.5,4.5]:
				draw_circle(p+Vector2(x,-2),3.4,ink,true,-1,true)
			draw_colored_polygon(PackedVector2Array([p+Vector2.UP,p+Vector2(-2,5),p+Vector2(2,5)]),ink)
			for x in [-4,0,4]:
				draw_line(p+Vector2(x,8),p+Vector2(x,12),ink,1.3,true)
			continue
		draw_colored_polygon(PackedVector2Array([p+Vector2(-5,0),p+Vector2(0,-9),p+Vector2(5,0),p+Vector2(0,9)]),gold)
		draw_circle(p,2,Color("412819"))
