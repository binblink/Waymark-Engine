class_name DoublePageGrimoireLayout
extends Control

signal choice_selected(index: int)

@onready var _page_flip: PageFlipPanel = $PageFlipPanel
@onready var _spread: GrimoireSpread = $PageFlipPanel/ContentRoot/Spread

var _chapter := ""
var _heading := ""
var _caption := ""
var _number := 0
var _instant := true

var _wounds := -1.0
var _plate_data := {}
var _atlas: Control
var _desk := ColorRect.new()
var _base_size := 27
var _current_page := Callable()


func begin_scene(first: int, instant: bool) -> void:
	_number = first - 1
	_instant = _instant or instant

func set_plate(inscription: String, signature: String, title: String, handwritten := "", compare_ink := false) -> void:
	_plate_data = {"inscription":inscription, "signature":signature, "title":title, "handwritten":handwritten, "compare_ink":compare_ink}


func set_winch(step: int, blocked: Callable, bell: Callable) -> void:
	_plate_data.winch = step
	_plate_data.blocked = func(): return _page_flip.turning or blocked.call()
	_plate_data.bell = bell
	if step>1 and _spread.winch.visible:
		_instant = true

func journal_paper() -> void:
	_plate_data["journal"] = true

func set_plate_style(ink: bool, flip: bool, decision := false) -> void:
	_plate_data["decision_plate"] = decision
	_plate_data["ink_on_paper"] = ink
	_plate_data["flip_illustration"] = flip


func _ready() -> void:
	_desk.mouse_filter = MOUSE_FILTER_IGNORE
	_desk.material = ShaderMaterial.new()
	_desk.material.shader = preload("res://scenes/book/layouts/desk.gdshader")
	add_child(_desk)
	move_child(_desk,0)
	_desk.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	_desk.hide()
	resized.connect(_fit)
	visibility_changed.connect(_reset_if_hidden)
	_spread.choice_selected.connect(_on_choice)
	_fit()


func _fit() -> void:
	var ratio := size / _page_flip.size
	_page_flip.scale = Vector2.ONE * minf(ratio.x, ratio.y)
	_page_flip.position = ((size - _page_flip.size * _page_flip.scale) * 0.5).round()
	if _page_flip.turning:
		_page_flip._sync_rect()


func _reset_if_hidden() -> void:
	if not is_visible_in_tree():
		_desk.hide()
		_instant = true
		if _page_flip.turning:
			_page_flip.cancel()


func apply_theme(skin: BookTheme) -> void:
	_spread.apply_theme(skin)


func configure(options: Dictionary) -> void:
	_page_flip.enabled = options.get("animate", true)
	_page_flip.duration = options.get("duration", 0.94)
	_spread.button_color = options.get("button_color", "")
	_base_size = int(options.get("font_size", 27))
	set_reading_size(_spread.reading_size)


func set_reading_size(index: int) -> void:
	_spread.reading_size = index
	var pt := _base_size + 4 * index
	for key in ["normal_font_size","bold_font_size"]:
		_spread._body.add_theme_font_size_override(key,pt)
		_spread._left.add_theme_font_size_override(key,pt)
	# Reflow from the first word of the visible spread, without replaying the scene.
	if _current_page.is_valid() and not _atlas and is_visible_in_tree() and not _page_flip.turning:
		_current_page.call()


func set_headings(chapter: String, heading: String, caption: String) -> void:
	_chapter = chapter
	_heading = heading
	_caption = caption


func set_wounds(wounds: float) -> void:
	_wounds = wounds


func set_page(text: String, choices: Array[String], illustration: Texture2D = null, character: Texture2D = null) -> void:
	_number += 1
	_desk.visible = _wounds>=0. or _plate_data.get("journal",false)
	var render := _spread.show_page.bind(text, choices, illustration, character, _chapter, _heading, _caption, _number, _wounds, _plate_data)
	var update := func():
		if _atlas:
			_atlas.hide()
			_atlas.queue_free()
			_atlas = null
		_spread.show()
		_current_page = render
		render.call()
	_plate_data = {}
	if _instant:
		_instant = false
		update.call()
	else:
		_page_flip.flip(update)


func show_atlas(atlas: String, choices: Array, state: Dictionary) -> bool:
	if atlas != "brumeval":
		return false
	_number += 1
	_plate_data = {}
	var update := func():
		if _atlas:
			_atlas.hide()
			_atlas.queue_free()
		_spread.hide()
		var view := preload("res://scenes/book/layouts/brumeval.gd").new()
		_atlas = view
		_spread.get_parent().add_child(view)
		view.present(_spread._skin, choices, state)
		view.travel.connect(_on_choice)
	if _instant:
		_instant = false
		update.call()
	else:
		_page_flip.flip(update)
	return true


func restore_offset(count: int) -> void:
	for i in count:
		if _atlas or (not _spread.decision_pending and _spread.continuation.is_empty()): break
		_instant = true
		_on_choice(0)

func _on_choice(index: int) -> void:
	if is_visible_in_tree() and not _page_flip.turning:
		if not _atlas and _spread.decision_pending:
			_plate_data = {"decision_plate":true, "ink_on_paper":true}
			set_page("",_spread.pending_choices,_spread._plate.texture)
			return
		if not _atlas and not _spread.continuation.is_empty():
			_plate_data = {"handwritten":_spread.pending_note,"compare_ink":_spread.compare_ink}
			_caption = ""
			_heading = ""
			_chapter = ""
			set_page(_spread.continuation, _spread.pending_choices)
			return
		choice_selected.emit(index)


func _unhandled_input(event: InputEvent) -> void:
	if not is_visible_in_tree() or _page_flip.turning:
		return
	if not _atlas and event.is_action_pressed("ui_accept") and _spread.is_linear:
		get_viewport().set_input_as_handled()
		if _spread.winch.visible:
			_spread.winch.pull()
		else:
			_on_choice(0)
