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

var winch := preload("res://scenes/book/layouts/winch.gd").new()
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
var reading_size := 0
var button_color := ""
var _skin: BookTheme
var _insert: Control
var _left := RichTextLabel.new()
var _plate_bounds: Rect2
var _original_plate: Material
var _arrow := preload("res://scenes/book/layouts/turn_arrow.gd").new()
var continuation := ""
var pending_choices: Array[String] = []
var decision_pending := false
var pending_note := ""


func _ready() -> void:
	_plate_bounds = _plate.get_rect()
	_original_plate = _plate.material
	_left.position = Vector2(248,238)
	_left.size = Vector2(500,450)
	_body.position.x = 854
	_body.size.x = 500
	_left.scroll_active = false
	_left.bbcode_enabled = true
	_left.add_theme_constant_override("line_separation",1)
	add_child(_left)
	add_child(_arrow)
	add_child(winch)
	winch.dismiss()
	winch.pulled.connect(_select.bind(0))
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


var compare_ink := false
var comparison_center := Vector2.ZERO

func _note_spread(text: String, note: String) -> bool:
	var offset := text.find(note)
	if offset < 0:
		return false
	var page := _left if offset==0 else _body
	if offset>0: _write(_left,text.left(offset).strip_edges(),false)
	if compare_ink and offset>0:
		page = _left
		page.add_text("\n")
	else:
		page.clear()
	page.push_font(preload("res://assets/fonts/Caveat.ttf"),38+reading_size*3)
	page.push_color(WINE)
	page.add_text(note)
	page.pop()
	page.pop()
	var after := text.substr(offset+note.length()).strip_edges()
	if offset==0 or compare_ink:
		_write(_body,after,false)
		if after.is_empty() and _actions.visible: _body.hide()
	else:
		if not after.is_empty(): _body.add_text("\n"+after)
	if _left.get_content_height() > _left.size.y or _body.get_content_height() > _body.size.y:
		return false
	if offset==0 and not compare_ink:
		var inset := maxf(0.,(_left.size.y-maxi(_left.get_content_height(),_body.get_content_height()))*.33)
		_left.offset_top += inset
		if not _actions.visible: _body.offset_top += inset
	return true


func _at_boundary(text: String, i: int) -> bool:
	return i >= text.length() or text[i]=="\n" or (i>0 and i+1<text.length() and text[i]==" " and text[i-1] in ".!?…»" and text[i+1]==text[i+1].to_upper())

func _rank(text: String, i: int) -> int:
	if text[i]=="\n": return 0
	return 2 if text.rfind("«",i)>text.rfind("»",i) else 1

func _breaks(text: String, near: int) -> Array[int]:
	var points: Array[int] = []
	for i in range(1,text.length()-1):
		if _at_boundary(text,i): points.append(i)
	points.sort_custom(func(a,b):
		var ra := _rank(text,a)
		var rb := _rank(text,b)
		return ra<rb if ra!=rb else absi(a-near)<absi(b-near))
	return points

func _sentence_cut(text: String, limit: int, floor_at: int) -> int:
	if limit >= text.length(): return text.length()
	for i in range(limit,maxi(0,floor_at),-1):
		if _at_boundary(text,i):
			return i
	return limit


func _fill_left(text: String, initial: bool, balance := false) -> String:
	var cut := _cut(_left,text,initial,_left.size.y)
	_write(_body,text.substr(cut).strip_edges(),false)
	var line := _skin.font_regular.get_height(_left.get_theme_font_size("normal_font_size"))
	var room := _body.size.y
	# On a short spread, give the facing page several lines of its own.
	if balance or _body.get_content_height() < minf(line*4.0,room*0.8):
		var height := _left.size.y
		while height > line*2:
			height -= line*0.65
			var trial := _cut(_left,text,initial,height)
			_write(_left,text.left(trial).strip_edges(),initial)
			var filled := _left.get_content_height()
			_write(_body,text.substr(trial).strip_edges(),false)
			if _body.get_content_height() > room: break
			if filled < 120 and cut < text.length() and not text.substr(cut).strip_edges().is_empty(): break
			cut = trial
			if _body.get_content_height() >= maxf(120,minf(filled*0.86,line*4.5 if not balance else height)): break
	# A brief exchange can fit in five lines at full width. Give it wider
	# margins so both speakers have room without stranding a reply.
	if not initial and not balance and cut<text.length() and room>=200:
		_write(_body,text.substr(cut).strip_edges(),false)
		if _body.get_content_height()<120 and _body.size.x>440:
			_write(_left,text.left(cut).strip_edges(),false)
			if _left.get_content_height()<300:
				for page in [_left,_body]:
					page.position.x += 36
					page.size.x -= 72
				return _fill_left(text,initial,true)
	if cut<text.length() and text[cut]!="\n":
		_write(_left,text.left(cut).strip_edges(),initial)
		_write(_body,text.substr(cut).strip_edges(),false)
		var full := _left.get_content_height() >= 500 and not balance and not _actions.visible
		var minimum := clampi(mini(_left.get_content_height(),_body.get_content_height()),120 if reading_size==0 else 90,150)
		if text.length()<410:
			minimum = mini(minimum,120)
		var best := 4
		for i in _breaks(text,cut):
			var rank := _rank(text,i)
			if rank>=best: continue
			_write(_left,text.left(i).strip_edges(),initial)
			var lh := _left.get_content_height()
			if lh<minimum or lh>_left.size.y or (full and lh<500): continue
			_write(_body,text.substr(i).strip_edges(),false)
			var rh := _body.get_content_height()
			if rh<minimum or rh>room: continue
			# Preserve a full opening page when only a short paragraph fits above the fold.
			if not balance and lh<300 and rh>lh*1.65: continue
			cut = i
			best = rank
			if rank==0: break
		if best>0 and not balance and not initial and text.length()<310 and room>=300 and _left.size.x>440:
			for page in [_left,_body]:
				page.position.x += 52
				page.size.x -= 104
			return _fill_left(text,false,true)
	_write(_left,text.left(cut).strip_edges(),initial)
	return text.substr(cut).strip_edges()



# Keep a large plate when possible. Otherwise place the opening sentences
# beneath a smaller drawing, reserving room for every choice on the right.
func _flow_under_plate(text: String) -> String:
	_write(_body, text, false)
	if _body.get_content_height() <= _body.size.y:
		return text
	var boundaries := _breaks(text,0)
	for spacing in [2, 1]:
		for column in [_left, _body]:
			column.add_theme_constant_override("line_separation", spacing)
		for cut in boundaries:
			_write(_left, text.left(cut).strip_edges(), false)
			var height := _left.get_content_height()
			if height < (95 if reading_size>0 else 120):
				continue
			var side := _left.offset_bottom - height - _plate_bounds.position.y - 12
			if side < (340 if reading_size>0 and pending_choices.size()>=3 else 392):
				continue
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
		column.add_theme_constant_override("line_separation", 2)
	return text


# Reserve the choices only on the last spread. If they push a paragraph
# off the page, redistribute the whole passage instead of leaving a tail.
func _paginate(source: String, has_title: bool, under_plate: bool, note: String) -> void:
	var two := _left.visible
	var initial := has_title and not two
	var text := source.replace("\n\n","\n")
	var right := text
	for compact in [false,true]:
		if compact:
			for page in [_left,_body]:
				page.add_theme_constant_override("line_separation",0)
				page.add_theme_constant_override("paragraph_separation",roundi(page.get_theme_font_size("normal_font_size")*0.42))
		if two:
			if not note.is_empty() and _note_spread(text,note): return
			# A brief prompt belongs on the left, with the alternatives opposite.
			if not has_title and _actions.visible and note.is_empty() and text.length()<215:
				_write(_left,text,false)
				var height := _left.get_content_height()
				if height>=120 and height<=_left.size.y and (height<=255 or text.length()<=165):
					_left.offset_top += (_left.size.y-height)*.4
					_body.clear()
					_body.hide()
					return
			right = _fill_left(text,has_title)
			# Short dialogue without buttons: keep both columns together,
			# with matching insets rather than a full-width strip at the top.
			if not has_title and not _actions.visible and note.is_empty() and _left.size.x == 500 and _left.get_content_height() < 500 and text.length() < 510:
				for page in [_left,_body]:
					page.position.x += 32
					page.size.x -= 64
				right = _fill_left(text,false,true)
		_write(_body,right,initial)
		if note.is_empty() and _body.get_content_height()<=_body.size.y and (not two or not right.is_empty() or _actions.visible and _body.size.y<145):
			# Enlarged prose can strand the speaker on the facing page. Give
			# long, linear scenes a continuation instead of cutting the reply.
			if two and reading_size>0 and not _actions.visible and text.length()>420:
				var end := _left.get_parsed_text().strip_edges()
				if end.rfind("«")>end.rfind("»") or (end.ends_with("»") and not right.is_empty() and right[0]!=right[0].to_upper()):
					continue
			if two and not has_title and not _actions.visible and note.is_empty() and _left.size.x < 500:
				var inset := maxf(0.,(minf(_left.size.y,_body.size.y)-maxf(_left.get_content_height(),_body.get_content_height()))*.35)
				_left.offset_top += inset
				_body.offset_top += inset
			return
	if under_plate:
		right = _flow_under_plate(text)
		if _left.visible:
			_write(_body,right,false)
			return
	_body.offset_bottom = 689
	_write(_body,text,initial)
	var total := _body.get_content_height()
	var fraction := 0.57 if two else 0.44
	var capacity := _body.size.y + (_left.size.y if two else 0.0)
	var goal := minf(total*fraction,capacity-32)
	var split := _cut(_body,text,initial,goal)
	split = _sentence_cut(text,split,maxi(split-125,split*2/3))
	if not two and total < 760 and not has_title:
		# A short illustrated opening should not strand a single sentence on the back.
		var paragraph := text.find("\n")
		if paragraph>0:
			_write(_body,text.left(paragraph),initial)
			if _body.get_content_height()>=120 and _body.get_content_height()<=_body.size.y:
				split = paragraph
	if has_title and not two:
		split = _sentence_cut(text,split,0)
	# Keep the handwritten message intact, including on an enlarged page.
	if not note.is_empty() and text.find(note)>0:
		split = text.find(note)
	var first := text.left(split).strip_edges()
	right = _fill_left(first,has_title,true) if two else first
	_write(_body,right,initial)
	if _body.get_content_height()>_body.size.y:
		var limit := _cut(_body,right,initial,_body.size.y)
		split = first.length()-right.length()+limit
		_write(_body,right.left(limit).strip_edges(),initial)
	continuation = text.substr(split).strip_edges()
	if not note.is_empty() and continuation.contains(note):
		pending_note = note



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
	var decision: bool = plate_data.get("decision_plate",false) and landscape != null and not choices.is_empty()
	decision_pending = decision and not text.is_empty()
	_body.visible = not decision or decision_pending
	if decision:
		_plate.size = Vector2(492,656)
		_plate.position = Vector2(252,64)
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
	pending_note = ""
	pending_choices = choices
	if decision_pending: choices = []
	_prepare_choices(choices)
	_body.offset_bottom = 689 if choices.is_empty() else _actions.offset_top - 3
	_left.clear()
	_left.position.x = 248
	_body.position.x = 854
	_left.size.x = 500
	_body.size.x = 500
	_left.visible = not _plate.visible and not _insert and wounds < 0 and caption.is_empty()
	for column in [_left, _body]:
		column.add_theme_constant_override("line_separation", 2 if wounds < 0 else 1)
		column.add_theme_constant_override("paragraph_separation", roundi(column.get_theme_font_size("normal_font_size") * 0.53))
	_heading.position.x = 238 if _left.visible else 840
	_chapter.position.x = 303 if _left.visible else 905
	var has_title := _heading.visible or _chapter.visible
	_left.offset_top = 238 if has_title else 92
	_body.offset_top = (150 if _left.visible else 238) if has_title else 92
	var note: String = plate_data.get("handwritten","")
	compare_ink = plate_data.get("compare_ink",false)
	if compare_ink:
		if text.begins_with(note):
			comparison_center = Vector2(498,552)
		else:
			comparison_center = Vector2(1104,155)
			_body.offset_top += 125
	var under_plate: bool = _plate.visible and plate_data.get("ink_on_paper",false) and not has_title and caption.is_empty() and not _insert and not actor
	_actions.visible = not choices.is_empty()
	winch.dismiss()
	if plate_data.has("winch"):
		_plate.position = Vector2(247,102)
		_plate.size = Vector2(500,500)
		_plate.material = winch.ink
		winch.present(plate_data.winch-1,reading_size,plate_data.blocked,plate_data.bell)
		_write(_body,text.replace("\n\n","\n"),false)
		_body.offset_top = maxf(92,390-_body.get_content_height()/2.0)
	elif decision:
		if decision_pending:
			_write(_body,text,false)
			if _body.get_content_height() > _body.size.y:
				_body.position.x = 836
				_body.size.x = 536
				_body.add_theme_constant_override("line_separation",0)
				_body.add_theme_constant_override("paragraph_separation",roundi(_body.get_theme_font_size("normal_font_size")*0.42))
				_write(_body,text,false)
			_body.offset_top = maxf(92,390-_body.get_content_height()/2.0)
		else:
			_actions.offset_top = (92+_actions.offset_top)/2.0
	elif wounds >= 0.0:
		_body.rotation = deg_to_rad(-0.45-1.1*wounds)
		_body.push_font(preload("res://assets/fonts/Caveat.ttf"),38+reading_size*3)
		_body.push_customfx(_writing,{"wounds":wounds})
		_body.add_text(text)
		_body.pop()
		_body.pop()
	else:
		_paginate(text,has_title,under_plate,note)
		if under_plate and _left.visible:
			_paint(landscape,actor,plate_data)
		if not continuation.is_empty():
			choices = []
	is_linear = choices.is_empty()
	_arrow.visible = is_linear and not winch.visible
	_actions.visible = not is_linear
	if not is_linear and not decision and not _body.visible:
		_actions.offset_top = (92+_actions.offset_top)*.5
	elif not is_linear and not decision:
		_actions.offset_top = minf(_actions.offset_top, _body.offset_top + _body.get_content_height() + 34)
		_choices.alignment = BoxContainer.ALIGNMENT_BEGIN
	_actions.scroll_vertical = 0
	queue_redraw()


func _prepare_choices(entries: Array[String]) -> void:
	for child in _choices.get_children():
		_choices.remove_child(child)
		child.queue_free()
	var gap := 8 if entries.size() >= 4 else 12
	_choices.add_theme_constant_override("separation",gap)
	var height := maxi(0,entries.size()-1)*gap
	for index in entries.size():
		var button := PageChoice.new()
		button.configure(entries[index], _skin.font_bold)
		height += button.fit_reading(_actions.size.x,entries.size(),reading_size)
		if button_color != "":
			button.get_theme_stylebox("normal").bg_color = Color.from_string(button_color, JADE)
		button.pressed.connect(_select.bind(index))
		_choices.add_child(button)
	_actions.offset_top = _actions.offset_bottom - height - 6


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
	if compare_ink and continuation.is_empty():
		_ink_sample(comparison_center+Vector2(-111,-36),true)
		_ink_sample(comparison_center+Vector2(111,-36),false)
		_diamond(comparison_center,4,BRASS)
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


func _ink_sample(origin: Vector2, pair: bool) -> void:
	# Both fragments share the same downstroke and the hooked return stroke.
	for x in ([-15,15] if pair else [0]):
		_stroke(origin+Vector2(x,0),Vector2(12,-3),Vector2(-1,43),Vector2(-25,99),Vector2(16,60),5)
	var end := 49.0 if pair else 29.0
	_stroke(origin,Vector2(-end,53),Vector2(-end+24,44),Vector2(end+62,-6),Vector2(end-12,31),3)

func _stroke(origin: Vector2, a: Vector2, b: Vector2, c: Vector2, d: Vector2, width: float) -> void:
	var previous := a
	for i in range(1,41):
		var t := i/40.0
		var point := a.bezier_interpolate(b,c,d,t)
		draw_line(origin+previous,origin+point,WINE,width*(0.32+sin(t*PI)*0.82),true)
		previous = point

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
