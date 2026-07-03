extends Control

## Manual test harness for DiceRoller. Not part of the shipped component —
## a Button + Label wired up to visually verify rolls in the editor.

@onready var _dice_roller: DiceRoller = $DiceRoller
@onready var _roll_button: Button = $RollButton
@onready var _result_label: Label = $ResultLabel


func _ready() -> void:
	_roll_button.pressed.connect(_on_roll_pressed)
	_dice_roller.roll_started.connect(_on_roll_started)
	_dice_roller.dice_rolled.connect(_on_dice_rolled)


func _on_roll_pressed() -> void:
	_dice_roller.roll()


func _on_roll_started() -> void:
	_roll_button.disabled = true
	_result_label.text = "Rolling..."


func _on_dice_rolled(result: int) -> void:
	_roll_button.disabled = false
	_result_label.text = "Result: %d" % result
