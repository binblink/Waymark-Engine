class_name Duelist
extends Control

signal wounded

const BOLD := preload("res://assets/fonts/EBGaramond-Bold.ttf")
const REGULAR := preload("res://assets/fonts/EBGaramond-Regular.ttf")
const SWORD := preload("res://assets/combat/blades.svg")
const LUCK := preload("res://assets/combat/luck.svg")
const GOLD := Color("e6c27b")
const PAPER := Color("fff1d2")

@export var opponent := false
var skill: int
var hunter_mode := false
var luck: int
var _title: String
var _max_hp: int
var _hp: int
var _fraction: float
var _hurt: Tween
var _meter: Tween
var _float_text: Label
var _scratch: ScratchMark


func _ready() -> void:
	mouse_filter = MOUSE_FILTER_IGNORE
	_scratch = preload("res://scenes/combat/scratch_mark.tscn").instantiate()
	add_child(_scratch)
	_scratch.size = Vector2(150,145)
	_scratch.position = Vector2(115,-240)
	_float_text = Label.new()
	add_child(_float_text)
	_float_text.size = Vector2(size.x,80)
	_float_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_float_text.add_theme_font_override("font", BOLD)
	_float_text.add_theme_font_size_override("font_size", 58)
	_float_text.add_theme_color_override("font_outline_color", Color("28100d"))
	_float_text.add_theme_constant_override("outline_size", 7)


func setup(title: String, hp: int, maximum: int, ability: int, fortune: int, texture: Texture2D) -> void:
	if _hurt:
		_hurt.kill()
	if _meter:
		_meter.kill()
	_scratch.custom_texture = texture
	_scratch.prepare(0.3,false)
	_scratch.hide()
	_float_text.hide()
	_title = title
	_max_hp = maxi(1,maximum)
	_hp = hp
	_fraction = float(hp) / _max_hp
	skill = ability
	luck = fortune
	queue_redraw()


func prepare_impact(intensity: float, critical: bool) -> void:
	_scratch.prepare(intensity,critical)


func update_hp(hp: int) -> void:
	queue_redraw()
	if _hp == hp:
		return
	var delta_hp := hp - _hp
	_hp = hp
	if _meter:
		_meter.kill()
	_meter = create_tween()
	_meter.tween_method(_set_fill, _fraction, float(hp) / _max_hp, 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	if _hurt:
		_hurt.kill()
	_float_text.add_theme_font_size_override("font_size",68 if delta_hp < 0 and _scratch.critical else 58)
	_float_text.text = "%+d" % delta_hp
	_float_text.position = Vector2(0,-102)
	_float_text.modulate = Color("ffdbba" if delta_hp < 0 else "95ffd2")
	_float_text.show()
	_scratch.direction = 1.0 if opponent else -1.0
	_scratch.age = 0.0
	_scratch.visible = delta_hp < 0 and not hunter_mode
	if delta_hp < 0:
		wounded.emit()
	_scratch.modulate.a = 1.0
	_hurt = create_tween().set_parallel()
	_hurt.tween_property(_scratch,"age",1.0,0.64)
	_hurt.tween_property(_scratch, "modulate:a", 0.0, 0.48).set_delay(0.15)
	_hurt.tween_property(_float_text, "position:y", -176.0, 1.0).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_hurt.tween_property(_float_text, "modulate:a", 0.0, 0.45).set_delay(0.62)


func _set_fill(v: float) -> void:
	_fraction = clampf(v,0,1)
	queue_redraw()


func _draw() -> void:
	if _title.is_empty():
		return
	var mid := size.x / 2.0
	var font_size := 38
	while font_size > 18 and BOLD.get_string_size(_title,HORIZONTAL_ALIGNMENT_LEFT,-1,font_size).x > size.x:
		font_size -= 1
	_caption(_title, mid, 43, font_size, PAPER, BOLD, size.x)
	var hue := Color("d6462e" if opponent else "12a797")
	var left := 23.0
	var span := size.x - left * 2.0
	for i in range(6,0,-1):
		draw_rect(Rect2(left-i,63-i,span+i*2,28+i*2),Color(hue,0.036))
	draw_rect(Rect2(left,62,span,30),Color("090e10"))
	draw_rect(Rect2(left,62,span,30),GOLD,false,1)
	var fill := Rect2(left+3,65,(span-6)*_fraction,24)
	if fill.size.x > 0.0:
		_bevel(fill.grow_side(SIDE_BOTTOM,-13),hue.lightened(0.34),hue.darkened(0.09))
		_bevel(fill.grow_side(SIDE_TOP,-11),hue.darkened(0.43),hue)
	if _max_hp <= 30:
		for i in range(1,_max_hp):
			var x := left+3+(span-6)*i/_max_hp
			draw_line(Vector2(x,65),Vector2(x,89),Color(0,0,0,0.25),1)
	for x in [left, size.x-left]:
		var p := Vector2(x,77)
		_gem(p, 17, Color("24170c"))
		_gem(p, 15, GOLD)
		_gem(p, 13, Color("211913"))
		_gem(p, 8, hue)
		_gem(p, 4, hue.lightened(0.55))
	_caption("%d / %d" % [_hp,_max_hp],mid,85,23,Color.WHITE,BOLD)
	if hunter_mode:
		_caption("Force  %d     ·     Agilité  %d" % [luck,skill],mid,131,23,GOLD,BOLD)
		return
	_stat(mid if opponent else mid-79,SWORD,"Habileté",skill)
	if not opponent:
		_stat(mid+83,LUCK,"Chance",luck)
		_gem(Vector2(mid+4,124),3,GOLD)


func _bevel(rect: Rect2, top: Color, bottom: Color) -> void:
	var corners := PackedVector2Array([rect.position,rect.position+Vector2.RIGHT*rect.size.x,
		rect.end,rect.position+Vector2.DOWN*rect.size.y])
	draw_polygon(corners,PackedColorArray([top,top,bottom,bottom]))


func _gem(p: Vector2, radius: float, color: Color) -> void:
	draw_colored_polygon(PackedVector2Array([p+Vector2.LEFT*radius,p+Vector2.UP*radius,
		p+Vector2.RIGHT*radius,p+Vector2.DOWN*radius]),color)


func _stat(x: float, icon: Texture2D, title: String, stat: int) -> void:
	draw_texture_rect(icon,Rect2(x-68,110,28,28),false)
	_caption(title,x,131,21,Color("ebdfc9"),REGULAR)
	_caption(str(stat),x+49,132,25,GOLD,BOLD)


func _caption(text: String, x: float, y: float, font_size: int, color: Color, font: Font, limit := -1.0) -> void:
	var width := font.get_string_size(text,HORIZONTAL_ALIGNMENT_LEFT,-1,font_size).x
	if limit > 0:
		width = minf(width,limit)
	var pos := Vector2(x-width/2,y)
	draw_string_outline(font,pos,text,HORIZONTAL_ALIGNMENT_LEFT,limit,font_size,5,Color("090906b0"))
	draw_string(font,pos,text,HORIZONTAL_ALIGNMENT_LEFT,limit,font_size,color)
