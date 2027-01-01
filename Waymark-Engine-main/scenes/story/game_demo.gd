extends Control

## Test harness wiring Book + DiceRoller + NarrativeController together —
## the first scene where a real JSON story actually plays, not hardcoded
## demo text.

@export var with_title := false
@export var demo_chapter_one := false

@onready var _book: Book = $Book
@onready var _dice_roller: DiceRoller = $DiceRoller
@onready var _validation_dialog: ValidationDialog = $ValidationDialog
@onready var _end_screen: EndScreen = $EndScreen
@onready var _combat_controller: CombatController = $CombatController
@onready var _combat_panel: CombatPanel = $CombatPanel
@onready var _narrative: NarrativeController = $NarrativeController


func _ready() -> void:
	_dice_roller.visible = false
	var session := preload("res://scripts/modules/session.gd").new()
	session.demo = session.demo or demo_chapter_one
	add_child(session)
	_narrative.session = session
	if scene_file_path == "res://scenes/story/preview.tscn" and OS.is_debug_build():
		_narrative.preview_id = FileAccess.get_file_as_string("res://.godot/waymark_preview.txt").strip_edges()
	session.setup(_narrative, _book, StoryLoader.settings, not _narrative.preview_id.is_empty())
	_narrative.start(_book, _dice_roller, _validation_dialog, _end_screen, _combat_controller, _combat_panel)
	if with_title and session.folio_menu and not _validation_dialog.visible:
		session.setup_title()
