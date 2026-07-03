extends Control

## Test harness wiring Book + DiceRoller + NarrativeController together —
## the first scene where a real JSON story actually plays, not hardcoded
## demo text.

@onready var _book: Book = $Book
@onready var _dice_roller: DiceRoller = $DiceRoller
@onready var _validation_dialog: ValidationDialog = $ValidationDialog
@onready var _end_screen: EndScreen = $EndScreen
@onready var _combat_controller: CombatController = $CombatController
@onready var _combat_panel: CombatPanel = $CombatPanel
@onready var _narrative: NarrativeController = $NarrativeController


func _ready() -> void:
	_dice_roller.visible = false
	_narrative.start(_book, _dice_roller, _validation_dialog, _end_screen, _combat_controller, _combat_panel)
