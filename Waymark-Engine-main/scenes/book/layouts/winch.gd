extends Control

signal pulled
var ink := ShaderMaterial.new()
const PULL := 104.
var step := 0
var lift := 0.
var drag := false
var origin := 0.
var busy := false
var return_tween: Tween
var hint := Label.new()
var blocked := Callable()
var toll := Callable()

func _ready() -> void:
	ink.shader = preload("res://scenes/book/layouts/winch.gdshader")
	position = Vector2(247,102)
	size = Vector2(500,500)
	mouse_default_cursor_shape = CURSOR_POINTING_HAND
	hint.position = Vector2(-4,504)
	hint.size = Vector2(508,88)
	hint.mouse_filter = MOUSE_FILTER_IGNORE
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hint.add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	hint.add_theme_color_override("font_color",Color("792e1b"))
	add_child(hint)

func dismiss() -> void:
	if return_tween: return_tween.kill()
	drag = false
	hide()

func present(stage: int, level: int, lock: Callable, bell: Callable) -> void:
	if return_tween: return_tween.kill()
	mouse_default_cursor_shape = CURSOR_POINTING_HAND
	step = stage
	drag = false
	busy = false
	blocked = lock
	toll = bell
	hint.add_theme_font_size_override("font_size",23+level*3)
	hint.text = "Tirez la chaîne vers le bas\nou appuyez sur Entrée"
	ink.set_shader_parameter("still",PageFlipPanel.reduced_motion)
	_move(0.)
	show()

func _move(value: float) -> void:
	lift = value
	ink.set_shader_parameter("stroke",float(step)+lift)
	queue_redraw()

func _draw() -> void:
	var red := Color("7c2d1b")
	var gold := Color("97622c")
	for side in [-1,1]:
		var start := Vector2(250+side*53,610)
		draw_line(start,start+Vector2(62*side,0),gold,1.3,true)
		draw_circle(start+Vector2(65*side,0),2.3,gold)
	for i in 3:
		var at := Vector2(250+(i-1)*32,610)
		var points := PackedVector2Array([at+Vector2.UP*8,at+Vector2.RIGHT*7,at+Vector2.DOWN*8,at+Vector2.LEFT*7,at+Vector2.UP*8])
		draw_polyline(points,red if i<=step else gold,1.8,true)
		if i<=step:
			draw_colored_polygon(points.slice(0,4),red*Color(1,1,1,1. if i<step else lift))

func _gui_input(event: InputEvent) -> void:
	if busy or blocked.call(): return
	if event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT:
		if event.pressed and event.position.x>=300 and event.position.y>=105:
			if return_tween: return_tween.kill()
			origin = event.position.y-lift*PULL
			drag = true
			mouse_default_cursor_shape = CURSOR_DRAG
		elif drag:
			drag = false
			mouse_default_cursor_shape = CURSOR_POINTING_HAND
			if lift>=.55: pull()
			else:
				return_tween = create_tween()
				return_tween.tween_method(_move,lift,0.,.17)
		accept_event()
	elif drag and event is InputEventMouseMotion:
		_move(clampf((event.position.y-origin)/PULL,0.,1.))
		if lift>=1.: pull()
		accept_event()

func pull() -> void:
	if busy or blocked.call(): return
	busy = true
	drag = false
	mouse_default_cursor_shape = CURSOR_POINTING_HAND
	if return_tween: return_tween.kill()
	toll.call()
	return_tween = create_tween()
	return_tween.tween_method(_move,lift,1.,.12 if PageFlipPanel.reduced_motion else .36*(1.-lift)+.08).set_trans(Tween.TRANS_SINE)
	return_tween.tween_interval(.13)
	return_tween.tween_callback(func():
		if is_visible_in_tree() and not blocked.call(): pulled.emit()
		elif visible: present(step,roundi((hint.get_theme_font_size("font_size")-23)/3.),blocked,toll))
