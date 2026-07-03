class_name CombatPanel
extends CanvasLayer

## Standalone combat overlay — same family as DiceRoller/ValidationDialog/
## EndScreen (a sibling of Book in game_demo.tscn, not embedded in any
## particular book layout). Owns two small DiceRoller instances that get
## reused/relabeled across player, enemy and Luck-test rolls, so the visible
## dice mechanic is exactly the same widget already used for stat checks.
##
## Talks to CombatController purely through signals and public methods —
## it has no notion of Fighting Fantasy rules, only "roll some dice" and
## "show this state".

signal round_requested()
signal dice_resolved(player_sum: int, enemy_sum: int)
signal luck_test_requested(accepted: bool)
signal luck_dice_resolved(luck_sum: int)
signal result_acknowledged()

enum _RollPhase { NONE, PLAYER, ENEMY, LUCK }

## Pauses so the player has time to actually read each side's score before
## the next thing happens, instead of the round result flashing by.
const PAUSE_AFTER_PLAYER_ROLL := 1.0
const PAUSE_AFTER_ENEMY_ROLL := 1.2

@onready var _header_row: Control = $CenterContainer/Panel/Margin/Content/HeaderRow
@onready var _round_label: Label = $CenterContainer/Panel/Margin/Content/HeaderRow/RoundLabel

@onready var _duel_row: Control = $CenterContainer/Panel/Margin/Content/DuelRow
@onready var _player_medallion: Panel = $CenterContainer/Panel/Margin/Content/DuelRow/PlayerColumn/Medallion
@onready var _player_medallion_letter: Label = $CenterContainer/Panel/Margin/Content/DuelRow/PlayerColumn/Medallion/Letter
@onready var _player_scratch: ScratchMark = $CenterContainer/Panel/Margin/Content/DuelRow/PlayerColumn/Medallion/ScratchMarks
@onready var _player_name_label: Label = $CenterContainer/Panel/Margin/Content/DuelRow/PlayerColumn/NameLabel
@onready var _player_stamina_bar: ProgressBar = $CenterContainer/Panel/Margin/Content/DuelRow/PlayerColumn/StaminaBar
@onready var _player_stamina_label: Label = $CenterContainer/Panel/Margin/Content/DuelRow/PlayerColumn/StaminaLabel
@onready var _player_skill_chip: Label = $CenterContainer/Panel/Margin/Content/DuelRow/PlayerColumn/StatsRow/SkillChip
@onready var _player_luck_chip: Label = $CenterContainer/Panel/Margin/Content/DuelRow/PlayerColumn/StatsRow/LuckChip

@onready var _enemy_medallion: Panel = $CenterContainer/Panel/Margin/Content/DuelRow/EnemyColumn/Medallion
@onready var _enemy_medallion_letter: Label = $CenterContainer/Panel/Margin/Content/DuelRow/EnemyColumn/Medallion/Letter
@onready var _enemy_scratch: ScratchMark = $CenterContainer/Panel/Margin/Content/DuelRow/EnemyColumn/Medallion/ScratchMarks
@onready var _enemy_name_label: Label = $CenterContainer/Panel/Margin/Content/DuelRow/EnemyColumn/NameLabel
@onready var _enemy_stamina_bar: ProgressBar = $CenterContainer/Panel/Margin/Content/DuelRow/EnemyColumn/StaminaBar
@onready var _enemy_stamina_label: Label = $CenterContainer/Panel/Margin/Content/DuelRow/EnemyColumn/StaminaLabel
@onready var _enemy_skill_chip: Label = $CenterContainer/Panel/Margin/Content/DuelRow/EnemyColumn/StatsRow/SkillChip

@onready var _roll_for_label: Label = $CenterContainer/Panel/Margin/Content/DiceRow/RollForLabel
@onready var _dice_row: Control = $CenterContainer/Panel/Margin/Content/DiceRow
@onready var _die_a: DiceRoller = $CenterContainer/Panel/Margin/Content/DiceRow/DieA
@onready var _die_b: DiceRoller = $CenterContainer/Panel/Margin/Content/DiceRow/DieB
@onready var _score_board: Control = $CenterContainer/Panel/Margin/Content/ScoreBoard
@onready var _player_score_label: Label = $CenterContainer/Panel/Margin/Content/ScoreBoard/PlayerScoreLabel
@onready var _enemy_score_label: Label = $CenterContainer/Panel/Margin/Content/ScoreBoard/EnemyScoreLabel

@onready var _log_panel: Control = $CenterContainer/Panel/Margin/Content/LogPanel
@onready var _log: RichTextLabel = $CenterContainer/Panel/Margin/Content/LogPanel/LogMargin/Log

@onready var _action_area: Control = $CenterContainer/Panel/Margin/Content/ActionArea
@onready var _hint_label: Label = $CenterContainer/Panel/Margin/Content/ActionArea/HintLabel
@onready var _luck_prompt: Control = $CenterContainer/Panel/Margin/Content/ActionArea/LuckPrompt
@onready var _luck_prompt_label: Label = $CenterContainer/Panel/Margin/Content/ActionArea/LuckPrompt/PromptLabel
@onready var _luck_yes_button: Button = $CenterContainer/Panel/Margin/Content/ActionArea/LuckPrompt/Buttons/YesButton
@onready var _luck_no_button: Button = $CenterContainer/Panel/Margin/Content/ActionArea/LuckPrompt/Buttons/NoButton

@onready var _result_panel: Control = $CenterContainer/Panel/Margin/Content/ResultPanel
@onready var _result_title: Label = $CenterContainer/Panel/Margin/Content/ResultPanel/ResultTitle
@onready var _result_subtitle: Label = $CenterContainer/Panel/Margin/Content/ResultPanel/ResultSubtitle
@onready var _result_continue_button: Button = $CenterContainer/Panel/Margin/Content/ResultPanel/ContinueButton

const VICTORY_COLOR := Color(0.55, 0.42, 0.12, 1)
const DEFEAT_COLOR := Color(0.5, 0.15, 0.13, 1)
const DAMAGE_FLASH_COLOR := Color(1.0, 0.35, 0.3, 1)

var _roll_phase: int = _RollPhase.NONE
var _dice_done_count := 0
var _resolved_player_sum := 0
var _die_a_needs_click := false
var _die_b_needs_click := false
var _dice_idle_style: StyleBoxFlat
var _dice_highlight_style: StyleBoxFlat


func _ready() -> void:
	visible = false
	_build_dice_styles()

	for die in [_die_a, _die_b]:
		var die_panel: Panel = die.get_node("Panel")
		var value_label: Label = die_panel.get_node("ValueLabel")
		value_label.add_theme_font_size_override("font_size", 20)
		die.dice_rolled.connect(_on_die_rolled)
		die_panel.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

	_die_a.get_node("Panel").gui_input.connect(_on_die_gui_input.bind("a"))
	_die_b.get_node("Panel").gui_input.connect(_on_die_gui_input.bind("b"))

	_luck_yes_button.pressed.connect(func() -> void: luck_test_requested.emit(true))
	_luck_no_button.pressed.connect(func() -> void: luck_test_requested.emit(false))
	_result_continue_button.pressed.connect(func() -> void: result_acknowledged.emit())


## Both an idle and a highlighted style are built explicitly and always kept
## as the active override — removing the override entirely (rather than
## swapping to the idle one) falls back to the engine's default Panel style
## with no border at all, since the gold-bordered look baked into
## dice_roller.tscn lives in that very same override slot.
func _build_dice_styles() -> void:
	_dice_idle_style = StyleBoxFlat.new()
	_dice_idle_style.bg_color = Color(0.93, 0.87, 0.76, 1)
	_dice_idle_style.border_width_left = 4
	_dice_idle_style.border_width_top = 4
	_dice_idle_style.border_width_right = 4
	_dice_idle_style.border_width_bottom = 4
	_dice_idle_style.border_color = Color(0.62, 0.47, 0.2, 1)
	_dice_idle_style.corner_radius_top_left = 18
	_dice_idle_style.corner_radius_top_right = 18
	_dice_idle_style.corner_radius_bottom_left = 18
	_dice_idle_style.corner_radius_bottom_right = 18

	_dice_highlight_style = StyleBoxFlat.new()
	_dice_highlight_style.bg_color = Color(0.93, 0.87, 0.76, 1)
	_dice_highlight_style.border_width_left = 4
	_dice_highlight_style.border_width_top = 4
	_dice_highlight_style.border_width_right = 4
	_dice_highlight_style.border_width_bottom = 4
	_dice_highlight_style.border_color = Color(1.0, 0.84, 0.4, 1)
	_dice_highlight_style.corner_radius_top_left = 18
	_dice_highlight_style.corner_radius_top_right = 18
	_dice_highlight_style.corner_radius_bottom_left = 18
	_dice_highlight_style.corner_radius_bottom_right = 18
	_dice_highlight_style.shadow_color = Color(1.0, 0.84, 0.4, 0.55)
	_dice_highlight_style.shadow_size = 8

	for die in [_die_a, _die_b]:
		_set_die_highlight(die, false)


## Each of the player's own two dice is clicked independently — clicking one
## rolls only that die and clears its own highlight, the other stays
## highlighted (and clickable) until it gets its own click. The enemy's and
## the Luck-test's dice stay fully automatic (rolled together, no clicking).
func _on_die_gui_input(event: InputEvent, which: String) -> void:
	if not (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT):
		return

	var die: DiceRoller = _die_a if which == "a" else _die_b
	var needs_click: bool = _die_a_needs_click if which == "a" else _die_b_needs_click
	if not needs_click:
		return

	if which == "a":
		_die_a_needs_click = false
	else:
		_die_b_needs_click = false
	_set_die_highlight(die, false)

	if _roll_phase == _RollPhase.NONE:
		_roll_phase = _RollPhase.PLAYER
		_roll_for_label.text = "Vous"
		_hint_label.visible = false
		round_requested.emit()

	die.roll()


func _set_die_highlight(die: DiceRoller, on: bool) -> void:
	var panel: Panel = die.get_node("Panel")
	panel.add_theme_stylebox_override("panel", _dice_highlight_style if on else _dice_idle_style)


func show_combat(
	enemy_name: String,
	player_stamina: int, player_stamina_max: int, player_skill: int, player_luck: int,
	enemy_stamina: int, enemy_stamina_max: int, enemy_skill: int,
	damage_effect_texture: Texture2D = null
) -> void:
	visible = true
	_header_row.visible = true
	_duel_row.visible = true
	_dice_row.visible = true
	_score_board.visible = true
	_log_panel.visible = true
	_action_area.visible = true
	_result_panel.visible = false

	_log.text = ""
	_round_label.text = "Round 1"
	_roll_for_label.text = "—"
	_player_score_label.text = "Vous : –"
	_enemy_score_label.text = "%s : –" % enemy_name

	for medallion in [_player_medallion, _enemy_medallion]:
		medallion.modulate = Color.WHITE
	for name_label in [_player_name_label, _enemy_name_label]:
		name_label.modulate = Color.WHITE
	for scratch in [_player_scratch, _enemy_scratch]:
		scratch.visible = false
		scratch.custom_texture = damage_effect_texture

	_player_medallion_letter.text = "V"
	_player_name_label.text = "Vous"
	_player_skill_chip.text = "Habileté %d" % player_skill
	_player_luck_chip.text = "Chance %d" % player_luck
	_update_stamina(_player_stamina_bar, _player_stamina_label, player_stamina, player_stamina_max)

	_enemy_medallion_letter.text = enemy_name.substr(0, 1).to_upper()
	_enemy_name_label.text = enemy_name
	_enemy_skill_chip.text = "Habileté %d" % enemy_skill
	_update_stamina(_enemy_stamina_bar, _enemy_stamina_label, enemy_stamina, enemy_stamina_max)

	_ready_for_round_input()


func play_luck_dice() -> void:
	_luck_prompt.visible = false
	_roll_phase = _RollPhase.LUCK
	_roll_for_label.text = "Chance"
	_start_dice_pair()


func report_round(round_number: int, player_total: int, enemy_total: int, winner: String, damage: int, player_stamina: int, enemy_stamina: int) -> void:
	_round_label.text = "Round %d" % round_number
	_update_stamina(_player_stamina_bar, _player_stamina_label, player_stamina, int(_player_stamina_bar.max_value))
	_update_stamina(_enemy_stamina_bar, _enemy_stamina_label, enemy_stamina, int(_enemy_stamina_bar.max_value))

	var line: String
	match winner:
		"player":
			line = "Round %d — Force d'Attaque : Vous %d, %s %d. Il perd %d points d'Endurance." % [
				round_number, player_total, _enemy_name_label.text, enemy_total, damage
			]
			_play_damage_flash(false)
		"enemy":
			line = "Round %d — Force d'Attaque : Vous %d, %s %d. Vous perdez %d points d'Endurance." % [
				round_number, player_total, _enemy_name_label.text, enemy_total, damage
			]
			_play_damage_flash(true)
		_:
			line = "Round %d — Force d'Attaque égale (%d partout). Aucun effet." % [round_number, player_total]
	_append_log(line)


func offer_luck_test(won_round: bool) -> void:
	_luck_prompt_label.text = (
		"Vous remportez le round. Tenter votre Chance pour doubler les dégâts ?" if won_round
		else "Vous perdez le round. Tenter votre Chance pour réduire les dégâts ?"
	)
	_hint_label.visible = false
	_luck_prompt.visible = true


func report_luck_result(lucky: bool, adjusted_damage: int, player_stamina: int, enemy_stamina: int, player_luck: int, tester_won_round: bool) -> void:
	_update_stamina(_player_stamina_bar, _player_stamina_label, player_stamina, int(_player_stamina_bar.max_value))
	_update_stamina(_enemy_stamina_bar, _enemy_stamina_label, enemy_stamina, int(_enemy_stamina_bar.max_value))
	_player_luck_chip.text = "Chance %d" % player_luck
	_append_log("Chance %s — dégâts ajustés à %d." % ["favorable" if lucky else "défavorable", adjusted_damage])
	_play_damage_flash(not tester_won_round)


## Result screen shown once one side's Endurance hits 0 — same card, its
## normal content swapped out for a victory/defeat announcement until the
## player clicks through, so the narrative doesn't jump away mid-relish.
func show_result(victory: bool, enemy_name: String) -> void:
	_header_row.visible = false
	_duel_row.visible = false
	_dice_row.visible = false
	_score_board.visible = false
	_log_panel.visible = false
	_action_area.visible = false

	_result_title.text = "VICTOIRE" if victory else "DÉFAITE"
	_result_title.add_theme_color_override("font_color", VICTORY_COLOR if victory else DEFEAT_COLOR)
	_result_subtitle.text = (
		"Vous avez triomphé de %s." % enemy_name if victory
		else "%s a triomphé de vous." % enemy_name
	)
	_result_panel.visible = true


## Procedural "claw mark" hit feedback — no character art exists yet, so the
## medallion/name flash red and a scratch overlay flashes over the medallion
## rather than relying on a bespoke damage texture.
func _play_damage_flash(is_player: bool) -> void:
	var medallion: Panel = _player_medallion if is_player else _enemy_medallion
	var name_label: Label = _player_name_label if is_player else _enemy_name_label
	var scratch: Control = _player_scratch if is_player else _enemy_scratch

	scratch.visible = true
	scratch.modulate.a = 1.0

	var medallion_tween := create_tween()
	medallion_tween.set_loops(3)
	medallion_tween.tween_property(medallion, "modulate", DAMAGE_FLASH_COLOR, 0.08)
	medallion_tween.tween_property(medallion, "modulate", Color.WHITE, 0.08)

	var name_tween := create_tween()
	name_tween.set_loops(3)
	name_tween.tween_property(name_label, "modulate", DAMAGE_FLASH_COLOR, 0.08)
	name_tween.tween_property(name_label, "modulate", Color.WHITE, 0.08)

	var scratch_tween := create_tween()
	scratch_tween.tween_interval(0.2)
	scratch_tween.tween_property(scratch, "modulate:a", 0.0, 0.6)
	scratch_tween.tween_callback(func() -> void: scratch.visible = false)


func ready_for_next_round() -> void:
	_ready_for_round_input()


func hide_combat() -> void:
	visible = false
	_die_a_needs_click = false
	_die_b_needs_click = false
	_set_die_highlight(_die_a, false)
	_set_die_highlight(_die_b, false)


func _ready_for_round_input() -> void:
	_hint_label.visible = true
	_luck_prompt.visible = false
	_roll_phase = _RollPhase.NONE
	_dice_done_count = 0
	_player_score_label.text = "Vous : –"
	_enemy_score_label.text = "%s : –" % _enemy_name_label.text
	_die_a_needs_click = true
	_die_b_needs_click = true
	_set_die_highlight(_die_a, true)
	_set_die_highlight(_die_b, true)


func _start_dice_pair() -> void:
	_dice_done_count = 0
	_die_a.roll()
	_die_b.roll()


func _on_die_rolled(_result: int) -> void:
	_dice_done_count += 1
	if _dice_done_count < 2:
		return
	_dice_done_count = 0

	var side_sum := _die_a.get_last_result() + _die_b.get_last_result()

	match _roll_phase:
		_RollPhase.PLAYER:
			_resolved_player_sum = side_sum
			_player_score_label.text = "Vous : %d" % side_sum
			await get_tree().create_timer(PAUSE_AFTER_PLAYER_ROLL).timeout
			_roll_phase = _RollPhase.ENEMY
			_roll_for_label.text = "Ennemi"
			_start_dice_pair()
		_RollPhase.ENEMY:
			_enemy_score_label.text = "%s : %d" % [_enemy_name_label.text, side_sum]
			_roll_phase = _RollPhase.NONE
			await get_tree().create_timer(PAUSE_AFTER_ENEMY_ROLL).timeout
			dice_resolved.emit(_resolved_player_sum, side_sum)
		_RollPhase.LUCK:
			_roll_phase = _RollPhase.NONE
			luck_dice_resolved.emit(side_sum)


func _update_stamina(bar: ProgressBar, label: Label, current: int, max_value: int) -> void:
	bar.max_value = max_value
	bar.value = current
	label.text = "%d / %d" % [current, max_value]


func _append_log(text: String) -> void:
	_log.append_text(text + "\n")
	_log.scroll_to_line(_log.get_line_count())
