class_name DuelButton
extends Button

enum Kind { GOLD, OUTLINE, LINK }
@export var kind := Kind.GOLD

func _ready() -> void:
	var blank := StyleBoxEmpty.new()
	for state in ["normal", "hover", "pressed", "focus", "disabled", "hover_pressed"]:
		add_theme_stylebox_override(state, blank)
	var ink := Color("f0daae") if kind == Kind.LINK else Color.TRANSPARENT
	for state in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_hover_pressed_color"]:
		add_theme_color_override(state, ink)
	add_theme_font_override("font", preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	add_theme_font_size_override("font_size", 22 if kind == Kind.LINK else 25)
	if kind == Kind.LINK:
		add_theme_constant_override("icon_max_width", 26)
		add_theme_constant_override("h_separation", 10)
	mouse_default_cursor_shape = CURSOR_POINTING_HAND


func _draw() -> void:
	var lit := is_hovered() or has_focus()
	if kind == Kind.LINK:
		if lit:
			draw_line(Vector2(30,size.y-5),size - Vector2(30,5),Color("eac281"),1.5)
		return
	var edge := Color("fff3bf") if lit else Color("d5ad63")
	if kind == Kind.GOLD:
		for i in range(10,0,-1):
			draw_colored_polygon(_shape(-i * 1.5),Color(1.0,0.64,0.1,0.04 if lit else 0.016))
	draw_colored_polygon(_shape(0), Color("100f0be9"))
	draw_polyline(_shape(0), edge, 1.4, true)
	if kind == Kind.GOLD:
		var ramp := PackedColorArray()
		var shape := _shape(4)
		for point in shape:
			var col := Color("ffecae").lerp(Color("b47628"),point.y / size.y)
			if lit:
				col = col.lightened(0.25)
			if button_pressed:
				col = col.darkened(0.2)
			ramp.append(col)
		draw_polygon(shape, ramp)
		draw_polyline(_shape(5), Color("ffdd91"), 1.0, true)
		draw_polyline(_shape(8), Color("875023b0"), 1.0, true)
	for x in [15.0, size.x-15]:
		var p := Vector2(x, size.y * 0.5)
		draw_colored_polygon(PackedVector2Array([p+Vector2(-3,0),p+Vector2(0,-6),p+Vector2(3,0),p+Vector2(0,6)]), Color("75431b") if kind == Kind.GOLD else edge)
	var font := get_theme_font("font")
	var pt := get_theme_font_size("font_size")
	var ink := Color("291704") if kind == Kind.GOLD else Color("f8eaca")
	draw_string(font, Vector2(0, size.y * 0.5 + 8), text, HORIZONTAL_ALIGNMENT_CENTER, size.x, pt, ink)


func _shape(m: float) -> PackedVector2Array:
	var x := size.x - m
	var y := size.y - m
	return PackedVector2Array([Vector2(m+12,m),Vector2(x-12,m),Vector2(x,m+12),
		Vector2(x,y-12),Vector2(x-12,y),Vector2(m+12,y),Vector2(m,y-12),
		Vector2(m,m+12),Vector2(m+12,m)])
