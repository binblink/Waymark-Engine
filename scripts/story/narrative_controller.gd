class_name NarrativeController
extends Node

## Orchestrator that reads StoryLoader's parsed scenes and drives Book.
## Scene-scoped (not an autoload), matching Maeve's narrative_controller.gd
## — game state belongs to a play session, not a global singleton.

var flags: Dictionary = {}
var vars: Dictionary = {}

var _book: Book
var _dice_roller: DiceRoller
var _validation_dialog: ValidationDialog
var _end_screen: EndScreen
var _combat_controller: CombatController
var _combat_panel: CombatPanel

var _current_scene_id := ""
var _current_choices: Array = []
var _continue_next := ""
var _in_continue_mode := false
var _pending_roll: Dictionary = {}


func start(
	book: Book, dice_roller: DiceRoller, validation_dialog: ValidationDialog, end_screen: EndScreen,
	combat_controller: CombatController, combat_panel: CombatPanel
) -> void:
	_book = book
	_dice_roller = dice_roller
	_validation_dialog = validation_dialog
	_end_screen = end_screen
	_combat_controller = combat_controller
	_combat_panel = combat_panel

	_book.choice_selected.connect(_on_choice_selected)
	_dice_roller.dice_rolled.connect(_on_dice_rolled)
	_validation_dialog.continue_pressed.connect(restart)
	_end_screen.restart_pressed.connect(restart)
	_combat_controller.combat_finished.connect(_on_combat_finished)

	var report: Dictionary = StoryValidator.validate(
		StoryLoader.get_all_scenes(), StoryLoader.get_start_scene(), StoryLoader.get_load_errors()
	)
	var errors: Array = report["errors"]
	var warnings: Array = report["warnings"]

	var should_show_dialog := errors.size() > 0 or (warnings.size() > 0 and OS.is_debug_build())
	if should_show_dialog:
		_validation_dialog.show_report(errors, warnings)

	if errors.size() > 0:
		return

	# If the dialog is up for warnings-only, its "Continuer" button (wired
	# to restart() above) is what starts the story — calling restart()
	# here too would double-fire it the moment the dialog is dismissed.
	if not should_show_dialog:
		restart()


func restart() -> void:
	flags.clear()
	vars.clear()
	_play_scene(StoryLoader.get_start_scene())


func get_current_scene_id() -> String:
	return _current_scene_id


func select_choice(index: int) -> void:
	if _in_continue_mode:
		_play_scene(_continue_next)
		return

	if not _pending_roll.is_empty():
		# A roll is already resolving — ignore further choice clicks until
		# it lands, otherwise a second click could navigate away and then
		# get silently overridden when the pending roll's outcome fires.
		return

	if index < 0 or index >= _current_choices.size():
		push_warning("NarrativeController: index de choix invalide: %d" % index)
		return

	var choice: Dictionary = _current_choices[index]

	if choice.has("roll"):
		_pending_roll = choice["roll"]
		_dice_roller.visible = true
		_dice_roller.roll()
		return

	EffectRunner.apply_effects(choice.get("effects", []), vars)
	if choice.has("flag"):
		flags[choice["flag"]] = true

	_play_scene(choice.get("next", ""))


func _on_choice_selected(index: int) -> void:
	select_choice(index)


func _on_combat_finished(next_scene_id: String) -> void:
	_play_scene(next_scene_id)


func _on_dice_rolled(result: int) -> void:
	_dice_roller.visible = false

	if _pending_roll.is_empty():
		return

	var roll := _pending_roll
	_pending_roll = {}

	var stat_value := 0
	if roll.has("stat"):
		stat_value = int(vars.get(roll["stat"], 0))

	var success := DiceRollResolver.resolve_check(result, stat_value, roll.get("difficulty", 0))

	if success:
		EffectRunner.apply_effects(roll.get("success_effects", []), vars)
		_play_scene(roll.get("success_next", ""))
	else:
		EffectRunner.apply_effects(roll.get("failure_effects", []), vars)
		_play_scene(roll.get("failure_next", ""))


func _play_scene(scene_id: String) -> void:
	_current_scene_id = scene_id
	var scene: Dictionary = StoryLoader.get_scene(scene_id)

	if scene.get("end", null) != null:
		_end_screen.show_end(scene["end"], vars)
		return

	if scene.has("combat"):
		_combat_controller.start_combat(scene["combat"], vars, _combat_panel)
		return

	var text := _resolve_text(scene.get("text", ""))
	var illustration := _load_texture(scene.get("illustration", null))
	var character := _load_texture(scene.get("character", null))

	var raw_choices: Array = scene.get("choices", [])
	_current_choices = []
	for choice in raw_choices:
		if ConditionEvaluator.is_visible(choice, flags, vars):
			_current_choices.append(choice)

	if _current_choices.is_empty():
		_in_continue_mode = true
		_continue_next = scene.get("next", "")
		_book.set_page(text, [], illustration, character)
	else:
		_in_continue_mode = false
		var choice_labels: Array[String] = []
		for choice in _current_choices:
			choice_labels.append(EffectRunner.apply_templates(choice.get("text", ""), vars))
		_book.set_page(text, choice_labels, illustration, character)


func _resolve_text(text_field) -> String:
	if text_field is String:
		return EffectRunner.apply_templates(text_field, vars)

	if text_field is Array:
		var joined := ""
		for block in text_field:
			var block_text := ""
			if block is String:
				block_text = EffectRunner.apply_templates(block, vars)
			elif block is Dictionary:
				if not ConditionEvaluator.is_visible(block, flags, vars):
					continue
				block_text = EffectRunner.apply_templates(block.get("text", ""), vars)
			else:
				continue
			if joined != "":
				joined += "\n\n"
			joined += block_text
		return joined

	return ""


func _load_texture(path) -> Texture2D:
	if path == null or path == "":
		return null
	if not ResourceLoader.exists(path):
		push_warning("NarrativeController: ressource introuvable: %s" % path)
		return null
	return load(path) as Texture2D
