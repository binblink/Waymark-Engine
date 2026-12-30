class_name EndScreen
extends CanvasLayer

signal title_requested()
signal restart_pressed()
signal return_requested()
signal load_requested()

const VICTORY_COLOR := Color(0.55, 0.42, 0.12, 1)
const DEFEAT_COLOR := Color(0.5, 0.15, 0.13, 1)

@onready var _eyebrow_label: Label = $PanelContainer/Margin/VBoxContainer/EyebrowLabel
@onready var _title_label: Label = $PanelContainer/Margin/VBoxContainer/TitleLabel
@onready var _body_label: RichTextLabel = $PanelContainer/Margin/VBoxContainer/BodyLabel
@onready var _restart_button: Button = $PanelContainer/Margin/VBoxContainer/RestartButton
var folio
var main_button: Button
var back: Button
var load_button: Button


func _ready() -> void:
	visible = false
	back = _action("Revenir au choix",return_requested.emit)
	load_button = _action("Charger une sauvegarde",load_requested.emit)
	_restart_button.pressed.connect(_on_restart_pressed)

func _action(caption: String, action: Callable) -> Button:
	var button := _restart_button.duplicate() as Button
	button.text = caption
	var box := _restart_button.get_parent()
	box.add_child(button)
	box.move_child(button,_restart_button.get_index())
	button.pressed.connect(action)
	button.hide()
	return button

func set_actions(can_return: bool, can_load: bool) -> void:
	back.visible = can_return
	load_button.visible = can_load
	_restart_button.text = "Nouvelle partie" if can_load else "Recommencer"

func use_karn_theme() -> void:
	$PanelContainer.hide()
	$Dim.color = Color("140d09")
	folio = preload("res://scenes/book/hunter_book.gd").new()
	add_child(folio)
	folio.setup_book(preload("res://assets/karn/livre/village.png"))
	folio.art.set_shader_parameter("ink_on_paper",true)
	var nameplate: Label = folio.label(237,521,520,70,53,"Les Cloches de Karn")
	nameplate.add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	nameplate.add_theme_color_override("font_color",folio.RED)
	_eyebrow_label = folio.label(853,135,484,50,27)
	_title_label = folio.label(852,188,486,154,54)
	_title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_title_label.add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	back = _book_action("Revenir au choix",return_requested.emit,true)
	load_button = _book_action("Charger une sauvegarde",load_requested.emit)
	_restart_button = _book_action("Nouvelle partie",_on_restart_pressed)
	main_button = _book_action("Menu principal",title_requested.emit)

func _book_action(words: String,action: Callable,primary := false) -> Button:
	var item: Button = folio.button(886,0,418,words,action,primary)
	item.size.y = 58
	item.add_theme_font_size_override("font_size",27)
	item.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	return item

func _layout_end() -> void:
	main_button.visible = title_requested.has_connections()
	var items := [back,load_button,_restart_button,main_button].filter(func(item): return item.visible)
	for index in items.size():
		items[index].position.y = 505+(index-(items.size()-1)*.5)*79
	items.front().grab_focus()
	folio.modulate.a = 0.
	create_tween().tween_property(folio,"modulate:a",1.,.32)

func show_end(end_data: Dictionary, vars: Dictionary) -> void:
	var end_type: String = end_data.get("type", "death")
	var victory := end_type == "victory"
	_eyebrow_label.text = end_data.get("eyebrow", "VICTOIRE" if victory else "DÉFAITE")
	_eyebrow_label.add_theme_color_override("font_color", DEFEAT_COLOR if folio or end_type == "death" else VICTORY_COLOR)
	_title_label.text = end_data.get("title", "")

	var body := ""
	if end_type == "victory":
		var rewards: Array = end_data.get("rewards", [])
		if rewards.size() > 0:
			body += "[b]Récompenses :[/b]\n"
			for r in rewards:
				body += "- %s\n" % r
			body += "\n"

		var summary_vars: Array = end_data.get("effects_summary_vars", [])
		if summary_vars.size() > 0:
			body += "[b]Statistiques finales :[/b]\n"
			for v in summary_vars:
				body += "%s : %s\n" % [v, vars.get(v, 0)]

	_body_label.text = body
	_body_label.visible = body != ""

	visible = true
	if folio:
		folio.portrait.texture = load(end_data.get("illustration","res://assets/karn/livre/village.png"))
		_layout_end()


func _on_restart_pressed() -> void:
	visible = false
	restart_pressed.emit()
