extends Control

const Trim = preload("res://scenes/book/folio_trim.gd")
const Build = preload("res://scripts/modules/hunter_build.gd")
const INK := Color("382014")
const RED := Color("762d1b")
var pages: PageFlipPanel = preload("res://scenes/book/page_flip_panel.tscn").instantiate()
var portrait := TextureRect.new()
var art := ShaderMaterial.new()
var content: Control

func place(control: Control, x, y, w, h, point_size := 24) -> void:
	content.add_child(control)
	control.position = Vector2(x,y)
	control.size = Vector2(w,h)
	control.add_theme_font_size_override("font_size",point_size)
	control.add_theme_color_override("font_color",INK)

func label(x,y,w,h,point_size,caption := "") -> Label:
	var item := Label.new()
	item.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	item.text = caption
	place(item,x,y,w,h,point_size)
	return item

func button(x,y,w,caption,action: Callable,primary := false,style := Trim.AUTO,variation := -1) -> Button:
	var item := Button.new()
	item.text = caption
	item.pressed.connect(func():
		if not pages.turning:
			action.call())
	place(item,x,y,w,42,24 if w > 55 else 30)
	if style == Trim.AUTO: style = Trim.LEATHER if primary else Trim.STAMP
	Trim.dress(item,style,y%7 if variation<0 else variation)
	return item

func setup_book(plate: Texture2D = preload("res://assets/book/profiles.png")) -> void:
	set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	theme = Theme.new()
	theme.default_font = preload("res://assets/fonts/EBGaramond-Regular.ttf")
	add_child(pages)
	content = pages.get_content_root()
	pages.duration = 0.72
	resized.connect(fit)
	fit()
	var paper := TextureRect.new()
	paper.texture = preload("res://assets/book/folio.png")
	paper.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	place(paper,0,0,1600,900)
	portrait.texture = plate
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.shader = preload("res://scenes/book/layouts/illumination.gdshader")
	art.set_shader_parameter("has_landscape",true)
	portrait.material = art
	place(portrait,275,88,444,444)

func profile_art(index: int) -> void:
	var hunter := index == Build.HUNTER
	portrait.texture = preload("res://assets/karn/livre/village.png") if hunter else preload("res://assets/book/profiles.png")
	art.set_shader_parameter("has_portrait",hunter)
	if hunter:
		art.set_shader_parameter("landscape_region",Vector4(0,0,1,1))
		art.set_shader_parameter("portrait",preload("res://assets/karn/chasseur_duel.png"))
		art.set_shader_parameter("portrait_scale",Vector2(1.48,0.987))
	else:
		art.set_shader_parameter("landscape_region",Vector4((index%3)/3.0,floorf(index/3.0)*0.5,1.0/3,0.5))

func fit() -> void:
	pages.size = Vector2(1600,900)
	pages.scale = Vector2.ONE * minf(size.x/1600,size.y/900)
	pages.position = ((size-pages.size*pages.scale)*0.5).round()
