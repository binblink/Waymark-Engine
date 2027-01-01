class_name Book
extends Control

## Top-level book controller. Instantiates whichever layout scene the
## current BookTheme points to and forwards content/theme changes into it.
## Callers only ever talk to this stable API — never to the concrete
## layout directly — so swapping BookTheme (including its layout_scene)
## never requires callers to change.

signal choice_selected(index: int)

@export var theme_resource: BookTheme:
	set(value):
		theme_resource = value
		if is_inside_tree():
			_apply_theme()

var _layout: Control


func _ready() -> void:
	if theme_resource:
		_apply_theme()


func next_spread() -> int:
	return int(_layout._number)+1 if _layout and _layout.has_method("begin_scene") else 1

func begin_scene(first: int, instant := false) -> void:
	if _layout and _layout.has_method("begin_scene"):
		_layout.begin_scene(first,instant)

func restore_offset(count: int) -> void:
	if _layout and _layout.has_method("restore_offset"):
		_layout.restore_offset(count)

func set_theme_resource(new_theme: BookTheme) -> void:
	theme_resource = new_theme


func set_plate(inscription: String, signature: String, title: String, ink := false, flip := false, handwritten := "", decision := false, compare_ink := false) -> void:
	if _layout and _layout.has_method("set_plate"):
		_layout.set_plate(inscription, signature, title, handwritten, compare_ink)
	if _layout and _layout.has_method("set_plate_style"):
		_layout.set_plate_style(ink, flip, decision)


func set_winch(step: int, blocked: Callable, bell: Callable) -> void:
	if _layout and _layout.has_method("set_winch"):
		_layout.set_winch(step,blocked,bell)

func set_headings(chapter: String, heading: String, caption: String) -> void:
	if _layout and _layout.has_method("set_headings"):
		_layout.set_headings(chapter, heading, caption)


func set_page(text: String, choices: Array[String], illustration: Texture2D = null, character: Texture2D = null, wounds := -1.0) -> void:
	if _layout == null:
		push_warning("Book.set_page() called before a theme with a layout_scene was applied.")
		return
	if _layout.has_method("set_wounds"):
		_layout.set_wounds(wounds)
	_layout.set_page(text, choices, illustration, character)


func show_atlas(atlas: String, choices: Array, state: Dictionary) -> bool:
	if _layout and _layout.has_method("show_atlas"):
		return _layout.show_atlas(atlas, choices, state)
	return false


func _apply_theme() -> void:
	if _layout:
		_layout.queue_free()
		_layout = null

	if theme_resource == null or theme_resource.layout_scene == null:
		push_warning("BookTheme has no layout_scene assigned.")
		return

	_layout = theme_resource.layout_scene.instantiate()
	add_child(_layout)
	_layout.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_layout.apply_theme(theme_resource)
	if _layout.has_signal("choice_selected"):
		_layout.choice_selected.connect(_on_layout_choice_selected)


func _on_layout_choice_selected(index: int) -> void:
	choice_selected.emit(index)

func configure(style: Dictionary) -> void:
	if _layout and _layout.has_method("configure"):
		_layout.configure(style)
