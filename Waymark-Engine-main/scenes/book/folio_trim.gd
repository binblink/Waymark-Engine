extends Control

# Native buttons keep their labels, keyboard handling and hit rectangles.
enum { AUTO = -1, STAMP, LEATHER, SPINE, PAPER, SHORTCUT, ROW }
const FACE := preload("res://scenes/book/folio_trim.gdshader")
const STOCK := preload("res://assets/book/folio.png")
const GOLD := Color("efc474")
const INK := Color("602e16")
var item: Button
var kind: int
var surface := ShaderMaterial.new()
var selected := false

static func dress(button: Button, style: int, variation := 0, margin := 0) -> void:
	var trim := new()
	trim.name = "Trim"
	trim.kind = style
	trim.item = button
	trim.mouse_filter = MOUSE_FILTER_IGNORE
	trim.show_behind_parent = true
	trim.surface.shader = FACE
	trim.surface.set_shader_parameter("folio",STOCK)
	trim.surface.set_shader_parameter("kind",style)
	trim.surface.set_shader_parameter("variant",variation)
	button.add_child(trim)
	trim.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	var fill := ColorRect.new()
	fill.mouse_filter = MOUSE_FILTER_IGNORE
	fill.material = trim.surface
	fill.show_behind_parent = true
	trim.add_child(fill)
	fill.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	fill.offset_left = -12
	fill.offset_top = -12
	fill.offset_right = 12
	fill.offset_bottom = 12
	button.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	for state in ["normal","hover","pressed","disabled","focus","hover_pressed"]:
		var empty := StyleBoxEmpty.new()
		empty.content_margin_left = margin
		empty.content_margin_right = margin
		if style == PAPER:
			empty.content_margin_left = 43
			empty.content_margin_right = 16
		if style == ROW: empty.content_margin_left = 49
		button.add_theme_stylebox_override(state,empty)
	var dark := style in [LEATHER,SPINE,SHORTCUT]
	button.add_theme_color_override("font_color",Color("ffedc8") if dark else Color("402211"))
	for state in ["hover","pressed","focus","hover_pressed"]:
		button.add_theme_color_override("font_"+state+"_color",Color("fff3cf") if dark else Color("712510"))
	button.add_theme_color_override("font_disabled_color",Color("765637"))
	if dark:
		button.add_theme_color_override("font_shadow_color",Color("160e0aca"))
		button.add_theme_constant_override("shadow_offset_y",1)
	button.draw.connect(trim.refresh)
	trim.resized.connect(trim.refresh)
	trim.refresh()

static func select(button: Button, value: bool) -> void:
	var trim = button.get_node("Trim")
	trim.selected = value
	trim.refresh()

func refresh() -> void:
	surface.set_shader_parameter("extent",size)
	surface.set_shader_parameter("chosen",selected)
	surface.set_shader_parameter("focused",item.has_focus())
	surface.set_shader_parameter("hover",item.is_hovered())
	surface.set_shader_parameter("down",item.get_draw_mode()==BaseButton.DRAW_PRESSED)
	surface.set_shader_parameter("inactive",item.disabled)
	queue_redraw()

func _draw() -> void:
	if kind==PAPER or item.disabled: return
	if kind==ROW:
		if selected or item.has_focus() or item.is_hovered():
			var arrow := PackedVector2Array([Vector2(-13,-6),Vector2(3,0),Vector2(-13,6),Vector2(-9,0)])
			draw_set_transform(Vector2(size.x-12,size.y*.5))
			draw_colored_polygon(arrow,Color("812714"))
			draw_set_transform(Vector2.ZERO)
		return
	var dark := kind != STAMP
	var lit := item.has_focus() or item.is_hovered() or selected
	var ink := GOLD if dark else INK
	var cy := size.y*.5 + (1.5 if item.get_draw_mode()==BaseButton.DRAW_PRESSED else 0.)
	var font := item.get_theme_font("font")
	var room := (size.x-font.get_multiline_string_size(item.text,HORIZONTAL_ALIGNMENT_CENTER,-1,item.get_theme_font_size("font_size")).x)*.5
	if kind==SPINE:
		if room>18:
			var p := Vector2(12,cy)
			draw_circle(p,5,Color("22150c"),true,-1,true)
			draw_circle(p,4,Color("af7330"),true,-1,true)
			draw_circle(p+Vector2(-.8,-1),2.7,GOLD,true,-1,true)
			draw_circle(p+Vector2(-1.3,-1.7),1.2,Color("fff2bc"))
		return
	if room<24 or size.x<100: return
	for signum in [-1,1]:
		var origin := Vector2(15 if signum==1 else size.x-15,cy)
		draw_set_transform(origin,0,Vector2(signum,1))
		var r := 4.5 if lit else 3.2
		draw_colored_polygon(PackedVector2Array([Vector2(-r,0),Vector2(0,-r),Vector2(r,0),Vector2(0,r)]),ink)
		if room>44:
			var line := minf(48,room-28)
			draw_line(Vector2(6,0),Vector2(line,0),Color(ink,.76),1.3,true)
			draw_circle(Vector2(line,0),1.8,ink)
			for side in [-1,1]:
				draw_polyline(PackedVector2Array([Vector2(0,side*7),Vector2(6,side*3),Vector2(line*.78,0)]),Color(ink,.67),1.,true)
	draw_set_transform(Vector2.ZERO)
