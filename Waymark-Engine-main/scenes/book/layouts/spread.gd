class_name GrimoireSpread
extends Control

signal choice_selected(index: int)

const BRASS := Color("995f25")
const WINE := Color("852918")
const JADE := Color("103f3b")
@onready var _paper: TextureRect = $Paper
@onready var _plate: TextureRect = $Plate
@onready var _chapter: Label = $Chapter
@onready var _heading: Label = $Heading
@onready var _caption: Label = $Caption
@onready var _body: RichTextLabel = $StoryText
@onready var _actions: ScrollContainer = $Actions
@onready var _choices: VBoxContainer = $Actions/Choices

var _stains := preload("res://scenes/book/layouts/blood_stains.gd").new()
# A small drift of the pen, stable while the reader stays on the page.
class Handwriting extends RichTextEffect:
	var bbcode := "ink"

	func _process_custom_fx(glyph: CharFXTransform) -> bool:
		var pressure: float = glyph.env.wounds
		var advance := float(glyph.relative_index)
		glyph.offset.y += pressure*(sin(advance*0.26)*2.1+sin(advance*1.7)*0.65)
		glyph.color.a *= 1.0-pressure*(0.1+0.07*sin(advance*0.59))
		return true

var _writing := Handwriting.new()
var is_linear := false
var button_color := ""
var _skin: BookTheme
var _insert: Control
var _left := RichTextLabel.new()
var _plate_bounds: Rect2
var _original_plate: Material
var _arrow := preload("res://scenes/book/layouts/turn_arrow.gd").new()
var continuation := ""
var pending_choices: Array[String] = []


func _ready() -> void:
	_plate_bounds = _plate.get_rect()
	_original_plate = _plate.material
	_left.position = Vector2(260,238)
	_left.size = Vector2(474,450)
	_left.scroll_active = false
	_left.bbcode_enabled = true
	_left.add_theme_constant_override("line_separation",1)
	add_child(_left)
	add_child(_arrow)
	_arrow.pressed.connect(_select.bind(0))


func _write(page: RichTextLabel, text: String, initial: bool) -> void:
	page.clear()
	if initial and text.get_slice("\n",0).length() > 84 and text[0].to_upper() != text[0].to_lower():
		# Reserve two lines. The font's full line box includes space below the capital.
		var pt := page.get_theme_font_size("normal_font_size")
		var cap_size := roundi(pt * 72.0 / 27.0)
		var line_height := _skin.font_regular.get_height(pt)
		var trim := line_height * 1.65 - _skin.font_bold.get_height(cap_size)
		page.push_dropcap(text[0], _skin.font_bold, cap_size, Rect2(0,-cap_size * 0.195,5,trim), WINE)
		page.append_text(text.substr(1))
	else:
		page.append_text(text)


# Return a source offset so a split inside a paragraph never adds a newline.
func _cut(page: RichTextLabel, text: String, initial: bool, height: float) -> int:
	_write(page, text, initial)
	if page.get_content_height() <= height:
		return text.length()
	var low := 0
	var high := text.length()
	while high - low > 1:
		var mid := (high + low) / 2
		_write(page, text.left(mid), initial)
		if page.get_content_height() <= height:
			low = mid
		else:
			high = mid
	var cut := maxi(text.rfind(" ", low), text.rfind("\n", low))
	return cut if cut > 0 else maxi(low, 1)


func _note_spread(text: String, note: String) -> bool:
	var offset := text.find(note)
	if offset <= 0:
		return false
	_write(_left,text.left(offset).strip_edges(),false)
	_body.clear()
	_body.push_font(preload("res://assets/fonts/Caveat.ttf"),38)
	_body.push_color(WINE)
	_body.add_text(note)
	_body.pop()
	_body.pop()
	_body.add_text("\n\n"+text.substr(offset+note.length()).strip_edges())
	return _left.get_content_height() <= _left.size.y and _body.get_content_height() <= _body.size.y


func _fill_left(text: String, initial: bool) -> String:
	var line := _skin.font_regular.get_height(_left.get_theme_font_size("normal_font_size")) + _left.get_theme_constant("line_separation")
	var height := _left.size.y
	var cut := _cut(_left, text, initial, height)
	# Keep the last few lines together on the facing page.
	while height > line * 4:
		_write(_body, text.substr(cut).strip_edges(), false)
		if _body.get_content_height() >= minf(line * 3.5, _body.size.y * 0.8):
			break
		height -= line
		cut = _cut(_left, text, initial, height)
	# Keep a sentence together when it costs at most one line on the left.
	var boundary := cut
	while boundary > 0 and boundary < text.length():
		if text[boundary] == "\n":
			break
		if text[boundary] == " " and text[boundary - 1] in ".!?…»":
			# A lowercase continuation can be a speech tag, even after a closing quote.
			var following := text.substr(boundary + 1).strip_edges()
			if not following.is_empty() and following[0] == following[0].to_upper():
				break
		boundary -= 1
	if boundary > 0 and boundary < cut:
		_write(_left, text.left(cut), initial)
		var used := _left.get_content_height()
		_write(_left, text.left(boundary), initial)
		_write(_body, text.substr(boundary).strip_edges(), false)
		if used - _left.get_content_height() <= line + 2 and _left.get_content_height() >= 120 and _body.get_content_height() <= _body.size.y:
			cut = boundary
	_write(_left, text.left(cut).strip_edges(), initial)
	return text.substr(cut).strip_edges()


# Keep a large plate when possible. Otherwise place the opening sentences
# beneath a smaller drawing, reserving room for every choice on the right.
func _flow_under_plate(text: String) -> String:
	_write(_body, text, false)
	if _body.get_content_height() <= _body.size.y:
		return text
	var boundaries: Array[int] = []
	for i in range(1, text.length()-1):
		if text[i] == "\n" or (text[i] == " " and text[i-1] in ".!?…»" and text[i+1] == text[i+1].to_upper()):
			boundaries.append(i)
	for spacing in [2, 1]:
		for column in [_left, _body]:
			column.add_theme_constant_override("line_separation", spacing)
		for cut in boundaries:
			_write(_left, text.left(cut).strip_edges(), false)
			var height := _left.get_content_height()
			if height < 120:
				continue
			var side := _left.offset_bottom - height - _plate_bounds.position.y - 12
			if side < 300:
				break
			var rest := text.substr(cut).strip_edges()
			_write(_body, rest, false)
			if _body.get_content_height() > _body.size.y:
				continue
			_left.visible = true
			_left.offset_top = _left.offset_bottom - height
			_plate.size = Vector2(side,side)
			_plate.position.x = _plate_bounds.get_center().x - side / 2.0
			return rest
	_left.clear()
	for column in [_left, _body]:
		column.add_theme_constant_override("line_separation", 4)
	return text


func _fill_right(text: String, initial: bool) -> String:
	var cut := _cut(_body, text, initial, _body.size.y)
	if cut == text.length():
		return ""
	# A long personalised name can add one line opposite an illustration.
	if not _left.visible:
		for spacing in [3, 2, 1]:
			_body.add_theme_constant_override("line_separation", spacing)
			_write(_body, text, initial)
			if _body.get_content_height() <= _body.size.y:
				return ""
		_body.add_theme_constant_override("line_separation", 4)
	# Choices move to the last spread. Use the freed space for prose, keeping
	# enough text on the next spread to introduce those choices.
	_body.offset_bottom = 689
	var full := _cut(_body, text, initial, _body.size.y)
	_write(_body, text.substr(full).strip_edges(), false)
	if full == text.length() or _body.get_content_height() < 260:
		var height := _body.size.y
		var line := _skin.font_regular.get_height(_body.get_theme_font_size("normal_font_size")) + _body.get_theme_constant("line_separation")
		while height > line * 3:
			height -= line
			full = _cut(_body, text, initial, height)
			_write(_body, text.substr(full).strip_edges(), false)
			if _body.get_content_height() >= line * 6 or full < text.length() and height <= line * 6:
				break
		if full == text.length():
			full = cut
	_write(_body, text.left(full).strip_edges(), initial)
	return text.substr(full).strip_edges()


func apply_theme(skin: BookTheme) -> void:
	if not _stains.get_parent():
		add_child(_stains)
		move_child(_stains,_plate.get_index()+1)
	_skin = skin
	_paper.texture = skin.background
	for label in [_chapter, _heading, _caption, $LeftNumber, $RightNumber]:
		label.add_theme_font_override("font", skin.font_bold)
	for page in [_body, _left]:
		page.add_theme_font_override("normal_font", skin.font_regular)
		page.add_theme_font_override("bold_font", skin.font_bold)
		page.add_theme_color_override("default_color", skin.text_color)


func show_page(text: String, choices: Array[String], landscape: Texture2D, actor: Texture2D,
		chapter: String, heading: String, caption: String, number: int, wounds := -1.0, plate_data := {}) -> void:
	_stains.set_wounds(wounds)
	_chapter.text = chapter.to_upper()
	_chapter.visible = not chapter.is_empty()
	_heading.visible = not heading.is_empty()
	_heading.text = heading
	_fit_label(_heading, 51)
	_caption.text = caption
	_fit_label(_caption, 33)
	$LeftNumber.text = str(number * 2 - 1)
	$RightNumber.text = str(number * 2)
	_plate.position = _plate_bounds.position
	_plate.size = _plate_bounds.size
	_paint(landscape, actor, plate_data)
	if wounds >= 0 and actor and landscape:
		_plate.material = preload("res://scenes/combat/engraving.gd").make(landscape,actor)
	if _insert:
		_insert.queue_free()
		_insert = null
	if plate_data.get("inscription","") != "" or plate_data.get("title","") != "":
		var insert := preload("res://scenes/book/layouts/folio_insert.gd").new()
		_insert = insert
		add_child(insert)
		insert.position = _plate.position
		insert.size = _plate.size
		# A signed document turns with its own paper, without the landscape vignette.
		var document: bool = plate_data.get("title", "") == "" and landscape != null
		if document:
			_plate.hide()
		insert.present(plate_data, _skin, landscape if document else null)
	_body.clear()
	_body.rotation = 0.0
	continuation = ""
	pending_choices = []
	match choices.size():
		0, 1: _actions.offset_top = 574 if _plate.visible and choices.size() == 1 and choices[0].length() > 30 else 614
		2: _actions.offset_top = 502
		3: _actions.offset_top = 408
		_: _actions.offset_top = 352
	_body.offset_bottom = 689 if choices.is_empty() else _actions.offset_top - 3
	_left.clear()
	_left.visible = not _plate.visible and not _insert and wounds < 0 and caption.is_empty()
	for column in [_left, _body]:
		column.add_theme_constant_override("line_separation", 4 if wounds < 0 else 1)
	_heading.position.x = 238 if _left.visible else 840
	_chapter.position.x = 303 if _left.visible else 905
	var has_title := _heading.visible or _chapter.visible
	_left.offset_top = 238 if has_title else 104
	_body.offset_top = (150 if _left.visible else 238) if has_title else 104
	var note: String = plate_data.get("handwritten","")
	var handwritten := false
	if _left.visible:
		text = text.replace("\n\n","\n")
		handwritten = not note.is_empty() and choices.is_empty() and _note_spread(text,note)
		if not handwritten:
			text = _fill_left(text, has_title)
	elif _plate.visible and plate_data.get("ink_on_paper",false) and not has_title and caption.is_empty() and not _insert and wounds < 0 and not actor:
		text = _flow_under_plate(text.replace("\n\n","\n"))
		if _left.visible:
			_paint(landscape, actor, plate_data)
	if wounds >= 0.0:
		_body.rotation = deg_to_rad(-0.45-1.1*wounds)
		_body.push_font(preload("res://assets/fonts/Caveat.ttf"),maxi(38,_body.get_theme_font_size("normal_font_size")))
		_body.push_customfx(_writing,{"wounds":wounds})
		_body.add_text(text)
		_body.pop()
		_body.pop()
	elif not handwritten:
		continuation = _fill_right(text, not _left.visible and has_title)
		if not continuation.is_empty():
			pending_choices = choices
			choices = []
	for child in _choices.get_children():
		_choices.remove_child(child)
		child.queue_free()
	is_linear = choices.is_empty()
	_arrow.visible = is_linear
	_actions.visible = not is_linear
	if not is_linear:
		_actions.offset_top = minf(_actions.offset_top, _body.offset_top + _body.get_content_height() + 34)
		_choices.alignment = BoxContainer.ALIGNMENT_BEGIN
	var entries: Array[String] = choices.duplicate()
	for index in entries.size():
		var button := PageChoice.new()
		button.configure(entries[index], _skin.font_bold)
		if entries.size() >= 2:
			button.add_theme_font_size_override("font_size",24)
		if entries.size() >= 4 and not button.has_node("Hint"):
			button.custom_minimum_size.y = 58
			for state in ["normal","focus","hover","pressed","hover_pressed"]:
				var box := button.get_theme_stylebox(state)
				box.content_margin_top = 5
				box.content_margin_bottom = 5
		if button_color != "":
			button.get_theme_stylebox("normal").bg_color = Color.from_string(button_color, JADE)
		button.pressed.connect(_select.bind(index))
		_choices.add_child(button)
	_actions.scroll_vertical = 0
	queue_redraw()


func _select(index: int) -> void:
	choice_selected.emit(index)


func _fit_label(label: Label, pt: int) -> void:
	while pt > 22 and _skin.font_bold.get_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, -1, pt).x > label.size.x:
		pt -= 1
	label.add_theme_font_size_override("font_size", pt)


func _paint(landscape: Texture2D, actor: Texture2D, plate_data: Dictionary) -> void:
	_plate.visible = landscape != null or actor != null
	_plate.texture = landscape if landscape else actor
	_plate.material = _original_plate
	_plate.material.set_shader_parameter("ink_on_paper", plate_data.get("ink_on_paper", false))
	_plate.flip_h = plate_data.get("flip_illustration", false)
	var region := Vector4(0,0,1,1)
	if landscape is AtlasTexture:
		var atlas: AtlasTexture = landscape
		_plate.texture = atlas.atlas
		var rect := Rect2(atlas.region.position / atlas.atlas.get_size(), atlas.region.size / atlas.atlas.get_size())
		region = Vector4(rect.position.x, rect.position.y, rect.size.x, rect.size.y)
	_plate.material.set_shader_parameter("landscape_region",region)
	_plate.material.set_shader_parameter("portrait", actor)
	_plate.material.set_shader_parameter("has_landscape", landscape != null)
	_plate.material.set_shader_parameter("has_portrait", actor != null)
	if landscape:
		var ratio := _plate.size / landscape.get_size()
		_plate.material.set_shader_parameter("landscape_scale", ratio / maxf(ratio.x,ratio.y))
	if actor:
		var ratio := _plate.size / actor.get_size()
		_plate.material.set_shader_parameter("portrait_scale", ratio / maxf(ratio.x,ratio.y))


func _draw() -> void:
	if not is_node_ready():
		return
	if not _heading.visible and not _chapter.visible:
		if not _left.visible and not _caption.text.is_empty():
			_ornament(Vector2(498,647), 103)
	elif _left.visible:
		_ornament(Vector2(498,215), 153)
		_ornament(Vector2(1100,114), 103)
	else:
		_ornament(Vector2(1100,215), 153)
		_ornament(Vector2(498,647), 103)
	for x in [498,1100]:
		for side in [-1,1]:
			var p := Vector2(x+side*35,740)
			draw_line(p,p+Vector2(side*43,0),BRASS,1.3,true)
			_diamond(p,3,BRASS)
	if not _plate.visible and not _left.visible and not _insert:
		_compass(Vector2(498,370))


func _ornament(p: Vector2, width: float) -> void:
	for side in [-1,1]:
		var dir := Vector2(side,0)
		draw_line(p+dir*11,p+dir*width,BRASS,1.7,true)
		draw_line(p+dir*25+Vector2.DOWN*4,p+dir*width*0.65+Vector2.DOWN*4,BRASS,1.0,true)
		_diamond(p+dir*width,3,BRASS)
		_diamond(p+dir*18,4,BRASS)
	_diamond(p,10,BRASS)
	_diamond(p,6,JADE)


func _diamond(p: Vector2, r: float, color: Color) -> void:
	draw_colored_polygon(PackedVector2Array([p+Vector2.UP*r,p+Vector2.RIGHT*r,p+Vector2.DOWN*r,p+Vector2.LEFT*r]),color)


func _compass(p: Vector2) -> void:
	for radius in [102,108,159,165]:
		draw_arc(p,radius,0,TAU,128,BRASS,1.6,true)
	for i in 64:
		var d := Vector2.from_angle(i*TAU/64)
		draw_line(p+d*147,p+d*158,BRASS,1.6,true)
		if i % 4 == 0:
			var tip := p+d*(191 if i%16 == 0 else (146 if i%8 == 0 else 96))
			var normal := d.orthogonal()*19
			draw_colored_polygon(PackedVector2Array([p,tip,p+d*42+normal]),JADE)
			draw_colored_polygon(PackedVector2Array([p,tip,p+d*42-normal]),BRASS)
	draw_circle(p,20,BRASS)
	draw_circle(p,15,WINE)
