class_name EndScreen
extends CanvasLayer

signal restart_pressed()
signal return_requested()
signal load_requested()

const VICTORY_COLOR := Color(0.55, 0.42, 0.12, 1)
const DEFEAT_COLOR := Color(0.5, 0.15, 0.13, 1)

@onready var _eyebrow_label: Label = $PanelContainer/Margin/VBoxContainer/EyebrowLabel
@onready var _title_label: Label = $PanelContainer/Margin/VBoxContainer/TitleLabel
@onready var _body_label: RichTextLabel = $PanelContainer/Margin/VBoxContainer/BodyLabel
@onready var _restart_button: Button = $PanelContainer/Margin/VBoxContainer/RestartButton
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
	const Style := preload("res://scenes/book/karn_menu.gd")
	var background := TextureRect.new()
	background.texture = preload("res://assets/book/folio.png")
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	add_child(background)
	move_child(background,0)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Dim.color = Color("140d0980")
	$PanelContainer.add_theme_stylebox_override("panel",Style.frame())
	_title_label.add_theme_font_override("font",Style.TITLE)
	_title_label.add_theme_font_size_override("font_size",38)
	_title_label.add_theme_color_override("font_color",Style.PAPER)
	_eyebrow_label.add_theme_font_override("font",Style.TITLE)
	for button in [back,load_button,_restart_button]:
		Style.decorate(button)


func show_end(end_data: Dictionary, vars: Dictionary) -> void:
	var end_type: String = end_data.get("type", "death")
	var victory := end_type == "victory"
	_eyebrow_label.text = end_data.get("eyebrow", "VICTOIRE" if victory else "DÉFAITE")
	_eyebrow_label.add_theme_color_override("font_color", DEFEAT_COLOR if end_type == "death" else VICTORY_COLOR)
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


func _on_restart_pressed() -> void:
	visible = false
	restart_pressed.emit()
