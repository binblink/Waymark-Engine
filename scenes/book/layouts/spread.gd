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
var is_linear := false
var button_color := ""
var _skin: BookTheme


func apply_theme(skin: BookTheme) -> void:
	if not _stains.get_parent():
		add_child(_stains)
		move_child(_stains,_plate.get_index()+1)
	_skin = skin
	_paper.texture = skin.background
	for label in [_chapter, _heading, _caption, $LeftNumber, $RightNumber]:
		label.add_theme_font_override("font", skin.font_bold)
	_body.add_theme_font_override("normal_font", skin.font_regular)
	_body.add_theme_font_override("bold_font", skin.font_bold)
	_body.add_theme_color_override("default_color", skin.text_color)


func show_page(text: String, choices: Array[String], landscape: Texture2D, actor: Texture2D,
		chapter: String, heading: String, caption: String, number: int, wounds := 0.0) -> void:
	_stains.set_wounds(wounds)
	_chapter.text = chapter.to_upper()
	_heading.text = heading
	_fit_label(_heading, 51)
	_caption.text = caption
	_fit_label(_caption, 33)
	$LeftNumber.text = str(number * 2 - 1)
	$RightNumber.text = str(number * 2)
	_paint(landscape, actor)
	_body.clear()
	if not text.is_empty() and text[0].to_upper() != text[0].to_lower():
		_body.push_dropcap(text[0], _skin.font_bold, 78, Rect2(0,0,5,0), WINE)
		_body.append_text(text.substr(1))
	else:
		_body.append_text(text)
	_body.scroll_to_line(0)
	for child in _choices.get_children():
		_choices.remove_child(child)
		child.queue_free()
	is_linear = choices.is_empty()
	_actions.offset_top = 408 if choices.size() >= 3 else 507
	_body.offset_bottom = _actions.offset_top - 3
	var entries: Array[String] = choices.duplicate()
	if is_linear:
		entries.append("Tourner la page")
	for index in entries.size():
		var button := PageChoice.new()
		button.configure(entries[index], _skin.font_bold)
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


func _paint(landscape: Texture2D, actor: Texture2D) -> void:
	_plate.visible = landscape != null or actor != null
	_plate.texture = landscape if landscape else actor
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
	_ornament(Vector2(1100,215), 153)
	_ornament(Vector2(498,647), 103)
	for x in [498,1100]:
		for side in [-1,1]:
			var p := Vector2(x+side*35,740)
			draw_line(p,p+Vector2(side*43,0),BRASS,1.3,true)
			_diamond(p,3,BRASS)
	if not _plate.visible:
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
