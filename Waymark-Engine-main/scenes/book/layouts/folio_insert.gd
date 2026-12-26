extends Control

var paper: Texture2D
const SEAL_RECT := Rect2(352, 378, 113, 109)

# This control lives on the turning sheet, so its labels stay at native resolution.
func present(data: Dictionary, skin: BookTheme, background: Texture2D = null) -> void:
	mouse_filter = MOUSE_FILTER_IGNORE
	pivot_offset = size * 0.5
	if data.title != "":
		var title := line(data.title, skin.font_bold, 52, 189, 166)
		title.add_theme_color_override("font_color", Color("ffe6ae"))
		title.add_theme_color_override("font_outline_color", Color("1d1614"))
		title.add_theme_constant_override("outline_size", 9)
		title.add_theme_constant_override("shadow_offset_y", 4)
		modulate.a = 0
		scale = Vector2.ONE * 0.92
		var reveal := create_tween().set_parallel().set_trans(Tween.TRANS_SINE)
		reveal.tween_property(self,"modulate:a",1.0,1.3).set_delay(0.35)
		reveal.tween_property(self,"scale",Vector2.ONE,1.8)
		return

	paper = background
	rotation = deg_to_rad(-1.7)
	queue_redraw()
	var sections := String(data.inscription).split("\n\n", false)
	if sections.size() == 4:
		var mission := line(sections[0], skin.font_regular, 24, 47, 90)
		mission.add_theme_constant_override("line_spacing", -4)
		for i in range(1, 4):
			var pair := sections[i].split("\n", true, 1)
			var y := 155 + (i - 1) * 74
			var heading := line(pair[0].to_upper(), skin.font_bold, 19, y, 27)
			heading.add_theme_color_override("font_color", Color("802d21"))
			if pair.size() > 1:
				line(pair[1], skin.font_bold, 25, y + 24, 38)
	else:
		line(data.inscription, skin.font_regular, 23, 50, 320)
	var signature := line("", preload("res://assets/fonts/Caveat.ttf"), 47, 402, 68)
	signature.name = "Signature"
	signature.position.x = 78
	signature.size.x = 240
	signature.add_theme_color_override("font_color", Color("302023"))
	signature.add_theme_color_override("font_shadow_color", Color("55261e55"))
	signature.add_theme_constant_override("shadow_offset_x", 1)
	signature.add_theme_constant_override("shadow_offset_y", 2)
	set_signature(data.signature)


func set_signature(value: String) -> void:
	var signature: Label = $Signature
	var font := signature.get_theme_font("font")
	var pt := 47
	while pt > 12 and font.get_string_size(value, HORIZONTAL_ALIGNMENT_LEFT, -1, pt).x > signature.size.x - 6:
		pt -= 1
	signature.add_theme_font_size_override("font_size", pt)
	signature.text = value


func _draw() -> void:
	if not paper:
		return
	# Trace the ragged edge in the shadow, including the curled corner.
	for offset in [Vector2(1,3), Vector2(3,5), Vector2(4,7), Vector2(6,9)]:
		draw_texture_rect(paper, Rect2(offset, size), false, Color("37180530"))
	draw_texture_rect(paper, Rect2(Vector2.ZERO, size), false)

func line(content: String, font: Font, pt: int, y: float, height: float) -> Label:
	var item := Label.new()
	add_child(item)
	item.position = Vector2(85,y)
	item.size = Vector2(size.x-170,height)
	item.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	item.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	item.add_theme_font_override("font",font)
	item.add_theme_font_size_override("font_size",pt)
	item.add_theme_constant_override("line_spacing",0)
	item.add_theme_color_override("font_color",Color("462419"))
	item.text = content
	return item
