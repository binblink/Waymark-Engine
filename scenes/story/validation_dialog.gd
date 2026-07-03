class_name ValidationDialog
extends CanvasLayer

## Modal shown at startup if the story JSON has errors (always) or
## warnings (debug builds only) — same UX philosophy as Maeve's
## validation_dialog.gd: errors block starting the story, warnings don't.

signal continue_pressed()

@onready var _report_label: RichTextLabel = $PanelContainer/VBoxContainer/ReportLabel
@onready var _button: Button = $PanelContainer/VBoxContainer/CloseButton

var _has_errors := false


func _ready() -> void:
	visible = false
	_button.pressed.connect(_on_button_pressed)


func show_report(errors: Array, warnings: Array) -> void:
	_has_errors = errors.size() > 0

	var bbcode := ""
	for e in errors:
		bbcode += "[color=#c97a5f]✕ %s[/color]\n" % e
	for w in warnings:
		bbcode += "[color=#c99a4a]⚠ %s[/color]\n" % w
	_report_label.text = bbcode

	_button.text = "Fermer" if _has_errors else "Continuer"
	visible = true


func _on_button_pressed() -> void:
	visible = false
	if not _has_errors:
		continue_pressed.emit()
