extends Control

const ROMAN := preload("res://assets/fonts/EBGaramond-Regular.ttf")
const BOLD := preload("res://assets/fonts/EBGaramond-Bold.ttf")
const GOLD := Color("e6b365")
const IVORY := Color("ffedc8")
var session
var landscape := TextureRect.new()
var column := Control.new()
var choices: Array[Button] = []
var active: Button
var resume: Button
var start: Button
var load_slot: Button
var detail: Label

func _ready() -> void:
	set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	clip_contents = true
	landscape.texture = preload("res://assets/karn/brumeval_titre.png")
	landscape.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	var weather := ShaderMaterial.new()
	weather.shader = preload("res://scenes/story/title_rain.gdshader")
	landscape.material = weather
	add_child(landscape)
	landscape.mouse_filter = MOUSE_FILTER_IGNORE
	add_child(column)
	column.size = Vector2(640,900)
	column.draw.connect(_ornaments)
	resized.connect(_fit)
	_fit()
	_type("LES CLOCHES",113,55,7)
	_type("DE",184,29,5,GOLD)
	_type("KARN",193,142,6)
	resume = _choice("Continuer",session.load_with_transition.bind("auto"))
	start = _choice("Nouvelle partie",session.new_game)
	load_slot = _choice("Charger",session.open_load)
	_choice("Options",session.menu.open_book.bind("options"))
	_choice("Quitter",session.menu.open_book.bind("quit"))
	detail = _type("",781,23,1,Color("d4bd96"))
	session.menu.hidden.connect(_restore_focus)

func _fit() -> void:
	var ratio := minf(size.y/900.,size.x/1280.)
	column.scale = Vector2.ONE*ratio
	column.position = Vector2(maxf(0,(size.x-1600.*ratio)*.28)+44*ratio,(size.y-900.*ratio)*.5)
	var factor := maxf(size.x/16.,size.y/9.)
	landscape.size = Vector2(16,9)*factor
	landscape.position = (size-landscape.size)*Vector2(.84,.5)

func _type(words: String,y: int,points: int,tracking: int,tint := IVORY) -> Label:
	var label := Label.new()
	label.text = words
	label.position = Vector2(0,y)
	label.size = Vector2(640,points*1.35)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var face := FontVariation.new()
	face.base_font = BOLD if points>100 else ROMAN
	face.spacing_glyph = tracking
	label.add_theme_font_override("font",face)
	label.add_theme_font_size_override("font_size",points)
	label.add_theme_color_override("font_color",tint)
	label.add_theme_color_override("font_shadow_color",Color("000000df"))
	label.add_theme_constant_override("shadow_offset_y",3)
	label.mouse_filter = MOUSE_FILTER_IGNORE
	column.add_child(label)
	return label

func _ornaments() -> void:
	for side in [-1,1]:
		for y in [204,389]:
			var x: int = 320+side*(52 if y==204 else 18)
			var end: int = 320+side*(145 if y==204 else 203)
			column.draw_line(Vector2(x,y),Vector2(end,y),Color("d7ac6fb0"),1.25,true)
			_diamond(Vector2(x,y),3)
	_diamond(Vector2(320,389),7)

func _diamond(p: Vector2,r: float) -> void:
	column.draw_colored_polygon(PackedVector2Array([p+Vector2.UP*r,p+Vector2.RIGHT*r,p+Vector2.DOWN*r,p+Vector2.LEFT*r]),GOLD)

func _choice(words: String,action: Callable) -> Button:
	var item := Button.new()
	item.text = words
	item.position.x = 95
	item.size = Vector2(450,62)
	item.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	item.add_theme_font_override("font",ROMAN)
	item.add_theme_font_size_override("font_size",36)
	for state in ["normal","focus","pressed","hover","hover_pressed"]:
		item.add_theme_stylebox_override(state,StyleBoxEmpty.new())
	item.add_theme_color_override("font_color",IVORY)
	item.add_theme_color_override("font_shadow_color",Color("130902ed"))
	item.add_theme_constant_override("shadow_offset_y",2)
	var wash := TextureRect.new()
	wash.mouse_filter = MOUSE_FILTER_IGNORE
	wash.show_behind_parent = true
	var glow := GradientTexture2D.new()
	glow.width = 480
	glow.height = 66
	glow.fill = GradientTexture2D.FILL_RADIAL
	glow.fill_from = Vector2(.5,.5)
	glow.fill_to = Vector2(1.,.5)
	glow.gradient = Gradient.new()
	glow.gradient.colors = [Color("dc7b2442"),Color("dc7b2400")]
	wash.texture = glow
	wash.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	item.add_child(wash)
	wash.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	for state in ["hover","pressed","focus","hover_pressed"]:
		item.add_theme_color_override("font_"+state+"_color",GOLD)
	column.add_child(item)
	choices.append(item)
	item.pressed.connect(action)
	item.mouse_entered.connect(func():
		if not session.busy and not session.menu.visible:
			item.grab_focus())
	item.draw.connect(func():
		wash.visible = item.has_focus()
		if not item.has_focus(): return
		var width := ROMAN.get_string_size(item.text,HORIZONTAL_ALIGNMENT_CENTER,-1,36).x
		var gap := clampf(width*.5+27,98,165)
		for side in [-1,1]:
			var p := item.size*.5+Vector2(side*gap,0)
			item.draw_set_transform(p,0,Vector2(side,1))
			var jewel := PackedVector2Array([Vector2(-7,0),Vector2(0,-5),Vector2(7,0),Vector2(0,5)])
			item.draw_colored_polygon(jewel,GOLD)
			item.draw_circle(Vector2.ZERO,1.8,IVORY)
			var span := 211-gap
			for edge in [-1,1]:
				item.draw_polyline(PackedVector2Array([Vector2(3,edge*8),Vector2(13,edge*3),Vector2(span*.65,0)]),Color(GOLD,.79),1.2,true)
			item.draw_line(Vector2(9,0),Vector2(span,0),GOLD,1.25,true)
			item.draw_circle(Vector2(span,0),2,GOLD)
			item.draw_set_transform(Vector2.ZERO))
	item.focus_entered.connect(_select.bind(item))
	return item

func _select(item: Button) -> void:
	active = item
	detail.text = ""
	if item == resume:
		var data: Dictionary = session.slot_data("auto")
		if not data.is_empty():
			detail.text = "%s   ·   %s" % [data.vars.get("nom",""),session.menu._chapter(data.scene)]

func _restore_focus() -> void:
	if visible and active:
		active.grab_focus()

func present() -> void:
	show()
	session.shortcut.hide()
	session.ledger.hide()
	resume.visible = session.has_auto() and not session.slot_data("auto").is_empty()
	load_slot.visible = session.has_saves()
	var shown := choices.filter(func(item): return item.visible)
	for i in shown.size():
		var item: Button = shown[i]
		item.position.y = 431+(5-shown.size())*21+i*65
		item.focus_previous = item.get_path_to(shown[i-1])
		item.focus_next = item.get_path_to(shown[(i+1)%shown.size()])
		item.focus_neighbor_top = item.focus_previous
		item.focus_neighbor_bottom = item.focus_next
		item.focus_neighbor_left = NodePath(".")
		item.focus_neighbor_right = NodePath(".")
	shown.front().grab_focus()
	_select(shown.front())
