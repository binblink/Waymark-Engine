class_name DoublePageGrimoireLayout
extends Control

## Concrete v1 book layout: a single pre-illustrated open-book background
## (binding, wear and page texture already baked into the art) with two
## content overlays positioned over its left/right pages. Content-area
## rects are normalized to the *texture*, not the control, and are
## re-projected onto the actual letterboxed draw rect on every resize
## since the background uses STRETCH_KEEP_ASPECT_CENTERED.

signal choice_selected(index: int)

@export var left_page_rect := Rect2(0.13, 0.12, 0.32, 0.76)
@export var right_page_rect := Rect2(0.56, 0.12, 0.32, 0.76)

# Font sizes below are tuned for a draw_rect this tall (matches the size
# the layout was first visually verified at); everything scales from here
# so the text stays legible whether the book is a small embedded widget
# or filling an ultrawide monitor.
const REFERENCE_HEIGHT := 569.0
const BASE_TEXT_FONT_SIZE := 16
const BASE_BUTTON_FONT_SIZE := 16
const MIN_TEXT_FONT_SIZE := 10
const MIN_BUTTON_FONT_SIZE := 10
const BASE_ARROW_SIZE := 48.0
const MIN_ARROW_SIZE := 28.0

@onready var _background: TextureRect = $Background
@onready var _left_content: Control = $LeftContent
@onready var _illustration: TextureRect = $LeftContent/Illustration
@onready var _character: TextureRect = $LeftContent/Character
@onready var _right_content: Control = $RightContent
@onready var _page_flip: PageFlipPanel = $RightContent/PageFlipPanel
@onready var _story_text: RichTextLabel = $RightContent/PageFlipPanel/Viewport/ContentRoot/StoryText
@onready var _choices_container: VBoxContainer = $RightContent/PageFlipPanel/Viewport/ContentRoot/ChoicesContainer
@onready var _continue_arrow: ContinueArrowButton = $RightContent/ContinueArrow

var _theme: BookTheme
var _font_scale := 1.0
var _awaiting_continue := false


func _ready() -> void:
	resized.connect(_update_layout)
	_continue_arrow.pressed.connect(_on_choice_pressed.bind(0))
	_update_layout()


func apply_theme(theme: BookTheme) -> void:
	_theme = theme
	_background.texture = theme.background
	if theme.font_regular:
		_story_text.add_theme_font_override("normal_font", theme.font_regular)
	if theme.font_bold:
		_story_text.add_theme_font_override("bold_font", theme.font_bold)
	_story_text.add_theme_color_override("default_color", theme.text_color)
	_apply_continue_arrow_theme()
	_update_layout()


func _apply_continue_arrow_theme() -> void:
	var background := _continue_arrow.background_color
	var border := _continue_arrow.border_color
	if _theme.choice_button_style is StyleBoxFlat:
		var flat := _theme.choice_button_style as StyleBoxFlat
		background = flat.bg_color
		border = flat.border_color
	_continue_arrow.apply_theme_colors(background, border, _theme.text_color)


func set_page(text: String, choices: Array[String], illustration: Texture2D = null, character: Texture2D = null) -> void:
	# Illustration/character swap instantly — only the text+choices panel
	# turns, since that's the part the player is actually "reading".
	_illustration.texture = illustration
	_illustration.visible = illustration != null

	_character.texture = character
	_character.visible = character != null

	_page_flip.flip(_apply_text_and_choices.bind(text, choices))


func _apply_text_and_choices(text: String, choices: Array[String]) -> void:
	_story_text.text = text

	for child in _choices_container.get_children():
		child.queue_free()

	_awaiting_continue = choices.is_empty()
	_continue_arrow.visible = _awaiting_continue

	if _awaiting_continue:
		return

	for i in choices.size():
		var button := _make_styled_button(choices[i])
		button.pressed.connect(_on_choice_pressed.bind(i))
		_choices_container.add_child(button)


func _make_styled_button(label: String) -> Button:
	var button := Button.new()
	button.text = label
	if _theme:
		if _theme.font_regular:
			button.add_theme_font_override("font", _theme.font_regular)
		if _theme.choice_button_style:
			button.add_theme_stylebox_override("normal", _theme.choice_button_style)
			button.add_theme_stylebox_override("hover", _theme.choice_button_style)
			button.add_theme_stylebox_override("pressed", _theme.choice_button_style)
			button.add_theme_stylebox_override("focus", _theme.choice_button_style)
		button.add_theme_color_override("font_color", _theme.text_color)
	button.add_theme_font_size_override("font_size", _button_font_size())
	return button


func _on_choice_pressed(index: int) -> void:
	choice_selected.emit(index)


func _unhandled_input(event: InputEvent) -> void:
	if _awaiting_continue and event.is_action_pressed("ui_accept"):
		get_viewport().set_input_as_handled()
		choice_selected.emit(0)


func _update_layout() -> void:
	var draw_rect := _compute_background_draw_rect()
	_position_content(_left_content, draw_rect, left_page_rect)
	_position_content(_right_content, draw_rect, right_page_rect)

	_font_scale = draw_rect.size.y / REFERENCE_HEIGHT
	var text_font_size := maxi(MIN_TEXT_FONT_SIZE, roundi(BASE_TEXT_FONT_SIZE * _font_scale))
	_story_text.add_theme_font_size_override("normal_font_size", text_font_size)
	_story_text.add_theme_font_size_override("bold_font_size", text_font_size)

	for child in _choices_container.get_children():
		if child is Button:
			child.add_theme_font_size_override("font_size", _button_font_size())

	var arrow_size: float = maxf(MIN_ARROW_SIZE, BASE_ARROW_SIZE * _font_scale)
	_continue_arrow.offset_left = -arrow_size * 0.5
	_continue_arrow.offset_right = arrow_size * 0.5
	_continue_arrow.offset_top = -arrow_size * 0.5
	_continue_arrow.offset_bottom = arrow_size * 0.5


func _button_font_size() -> int:
	return maxi(MIN_BUTTON_FONT_SIZE, roundi(BASE_BUTTON_FONT_SIZE * _font_scale))


func _position_content(content: Control, draw_rect: Rect2, normalized_rect: Rect2) -> void:
	content.position = draw_rect.position + normalized_rect.position * draw_rect.size
	content.size = normalized_rect.size * draw_rect.size


func _compute_background_draw_rect() -> Rect2:
	var tex := _background.texture
	if tex == null or size.x <= 0 or size.y <= 0:
		return Rect2(Vector2.ZERO, size)

	var tex_size := tex.get_size()
	if tex_size.x <= 0 or tex_size.y <= 0:
		return Rect2(Vector2.ZERO, size)

	var tex_aspect := tex_size.x / tex_size.y
	var control_aspect := size.x / size.y

	var draw_size: Vector2
	if control_aspect > tex_aspect:
		draw_size = Vector2(size.y * tex_aspect, size.y)
	else:
		draw_size = Vector2(size.x, size.x / tex_aspect)

	var draw_pos := (size - draw_size) * 0.5
	return Rect2(draw_pos, draw_size)
