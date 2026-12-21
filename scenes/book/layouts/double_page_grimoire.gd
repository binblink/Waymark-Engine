class_name DoublePageGrimoireLayout
extends Control

signal choice_selected(index: int)

@onready var _page_flip: PageFlipPanel = $PageFlipPanel
@onready var _spread: GrimoireSpread = $PageFlipPanel/ContentRoot/Spread

var _chapter := ""
var _heading := ""
var _caption := ""
var _number := 0
var _wounds := 0.0


func _ready() -> void:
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
		_number = 0
		if _page_flip.turning:
			_page_flip.cancel()


func apply_theme(skin: BookTheme) -> void:
	_spread.apply_theme(skin)


func configure(options: Dictionary) -> void:
	_page_flip.enabled = options.get("animate", true)
	_page_flip.duration = options.get("duration", 0.94)
	_spread.button_color = options.get("button_color", "")
	var pt := int(options.get("font_size", 27))
	for key in ["normal_font_size","bold_font_size"]:
		_spread._body.add_theme_font_size_override(key,pt)


func set_headings(chapter: String, heading: String, caption: String) -> void:
	_chapter = chapter
	_heading = heading
	_caption = caption


func set_wounds(wounds: float) -> void:
	_wounds = wounds


func set_page(text: String, choices: Array[String], illustration: Texture2D = null, character: Texture2D = null) -> void:
	_number += 1
	var update := _spread.show_page.bind(text, choices, illustration, character, _chapter, _heading, _caption, _number, _wounds)
	if _number == 1:
		update.call()
	else:
		_page_flip.flip(update)


func _on_choice(index: int) -> void:
	if is_visible_in_tree() and not _page_flip.turning:
		choice_selected.emit(index)


func _unhandled_input(event: InputEvent) -> void:
	if not is_visible_in_tree() or _page_flip.turning:
		return
	if event.is_action_pressed("ui_accept") and _spread.is_linear:
		get_viewport().set_input_as_handled()
		_on_choice(0)
