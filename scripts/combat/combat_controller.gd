class_name CombatController
extends Node

## Orchestrates a single Fighting-Fantasy-style duel: reads player stats from
## the shared `vars` dictionary, drives CombatPanel round by round through
## CombatResolver, and hands control back to NarrativeController once one
## side's Endurance reaches 0. Scene-scoped, like NarrativeController — game
## state belongs to a play session, not a global singleton.
##
## Talks to CombatPanel entirely through signals/method calls rather than
## `await`ing its signals — same callback-driven style as NarrativeController
## and PageFlipPanel elsewhere in this project.

signal combat_finished(next_scene_id: String)

var _combat_data: Dictionary
var _vars: Dictionary
var _panel: CombatPanel

var _player_skill := 0
var _player_stamina := 0
var _player_stamina_max := 0
var _player_luck := 0

var _enemy_skill := 0
var _enemy_stamina := 0
var _enemy_stamina_max := 0

var _round := 0
var _pending_round: Dictionary = {}
var _victory := false


func start_combat(combat_data: Dictionary, vars: Dictionary, panel: CombatPanel) -> void:
	_combat_data = combat_data
	_vars = vars
	_panel = panel
	_round = 0

	_player_skill = int(vars.get(combat_data["player_skill_var"], 0))
	_player_stamina = int(vars.get(combat_data["player_stamina_var"], 0))
	_player_stamina_max = _player_stamina
	_player_luck = int(vars.get(combat_data["player_luck_var"], 0))

	_enemy_skill = int(combat_data["enemy_skill"])
	_enemy_stamina = int(combat_data["enemy_stamina"])
	_enemy_stamina_max = _enemy_stamina

	if not _panel.round_requested.is_connected(_on_round_requested):
		_panel.round_requested.connect(_on_round_requested)
		_panel.dice_resolved.connect(_on_dice_resolved)
		_panel.luck_test_requested.connect(_on_luck_test_requested)
		_panel.luck_dice_resolved.connect(_on_luck_dice_resolved)
		_panel.result_acknowledged.connect(_on_result_acknowledged)

	_panel.show_combat(
		combat_data.get("enemy_name", ""),
		_player_stamina, _player_stamina_max, _player_skill, _player_luck,
		_enemy_stamina, _enemy_stamina_max, _enemy_skill,
		_load_damage_effect(combat_data.get("damage_effect", ""))
	)


## Optional per-encounter override for the damage-flash art (a scratch mark
## by default) — lets a story swap in its own image, e.g. a sword slash for
## a human enemy, without the engine needing to know about monster "types".
func _load_damage_effect(path: String) -> Texture2D:
	if path == "" or not ResourceLoader.exists(path):
		return null
	return load(path) as Texture2D


func _on_round_requested() -> void:
	_round += 1


func _on_dice_resolved(player_sum: int, enemy_sum: int) -> void:
	var result := CombatResolver.resolve_round(player_sum, _player_skill, enemy_sum, _enemy_skill)
	var winner: String = result["winner"]
	var damage: int = result["base_damage"]

	if winner == "player":
		_enemy_stamina = maxi(0, _enemy_stamina - damage)
	elif winner == "enemy":
		_player_stamina = maxi(0, _player_stamina - damage)

	_pending_round = {
		"winner": winner,
		"damage": damage,
	}

	_panel.report_round(
		_round, player_sum + _player_skill, enemy_sum + _enemy_skill,
		winner, damage, _player_stamina, _enemy_stamina
	)

	if _combat_ended():
		_finish_combat()
		return

	if winner != "draw" and _player_luck > 0:
		_panel.offer_luck_test(winner == "player")
	else:
		_panel.ready_for_next_round()


func _on_luck_test_requested(accepted: bool) -> void:
	if not accepted:
		_panel.ready_for_next_round()
		return
	_panel.play_luck_dice()


func _on_luck_dice_resolved(luck_sum: int) -> void:
	var lucky := CombatResolver.test_luck(luck_sum, _player_luck)
	_player_luck = maxi(0, _player_luck - 1)

	var tester_won: bool = _pending_round["winner"] == "player"
	var base_damage: int = _pending_round["damage"]
	var adjusted_damage := CombatResolver.apply_luck_to_damage(base_damage, tester_won, lucky)
	var delta := adjusted_damage - base_damage

	if tester_won:
		_enemy_stamina = maxi(0, _enemy_stamina - delta)
	else:
		_player_stamina = maxi(0, _player_stamina - delta)

	_panel.report_luck_result(lucky, adjusted_damage, _player_stamina, _enemy_stamina, _player_luck, tester_won)

	if _combat_ended():
		_finish_combat()
	else:
		_panel.ready_for_next_round()


func _combat_ended() -> bool:
	return _player_stamina <= 0 or _enemy_stamina <= 0


func _finish_combat() -> void:
	_vars[_combat_data["player_stamina_var"]] = _player_stamina
	_vars[_combat_data["player_luck_var"]] = _player_luck
	_victory = _enemy_stamina <= 0
	_panel.show_result(_victory, _combat_data.get("enemy_name", ""))


func _on_result_acknowledged() -> void:
	_panel.hide_combat()
	var next_scene: String = _combat_data["victory_next"] if _victory else _combat_data["defeat_next"]
	combat_finished.emit(next_scene)
