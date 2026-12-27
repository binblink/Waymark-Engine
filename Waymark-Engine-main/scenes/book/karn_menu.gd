extends RefCounted

const GOLD := Color("bd9653")
const PAPER := Color("f6e2b9")
const INK := Color("352319")
const TITLE := preload("res://assets/fonts/EBGaramond-Bold.ttf")

static func frame() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("281b14")
	style.border_color = GOLD
	style.set_border_width_all(2)
	style.set_corner_radius_all(6)
	style.shadow_color = Color("00000088")
	style.shadow_size = 12
	return style

static func decorate(button: Button) -> void:
	button.add_theme_font_override("font",TITLE)
	button.add_theme_font_size_override("font_size",23)
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.custom_minimum_size = Vector2(410,50)
	for mode in ["normal","pressed","hover","focus","disabled"]:
		var style := StyleBoxFlat.new()
		style.bg_color = Color("16423d") if mode == "normal" else Color("752c1b")
		if mode == "disabled":
			style.bg_color = Color("36291f")
		style.set_border_width_all(1)
		style.border_color = GOLD if mode != "disabled" else Color("6b5030")
		style.set_corner_radius_all(3)
		button.add_theme_stylebox_override(mode,style)
		button.add_theme_color_override("font_"+mode+"_color",PAPER if mode != "disabled" else Color("b8a283"))
	button.add_theme_color_override("font_color",PAPER)
