class_name EndScreen
extends CanvasLayer

## Victory/death end screen. Only "Recommencer" is wired for now —
## "recharger la sauvegarde" and "menu principal" are deferred until
## the save system and main menu exist (per the agreed roadmap).

signal restart_pressed()

const VICTORY_COLOR := Color(0.55, 0.42, 0.12, 1)
const DEFEAT_COLOR := Color(0.5, 0.15, 0.13, 1)

@onready var _eyebrow_label: Label = $PanelContainer/Margin/VBoxContainer/EyebrowLabel
@onready var _title_label: Label = $PanelContainer/Margin/VBoxContainer/TitleLabel
@onready var _body_label: RichTextLabel = $PanelContainer/Margin/VBoxContainer/BodyLabel
@onready var _restart_button: Button = $PanelContainer/Margin/VBoxContainer/RestartButton


func _ready() -> void:
	visible = false
	_restart_button.pressed.connect(_on_restart_pressed)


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
