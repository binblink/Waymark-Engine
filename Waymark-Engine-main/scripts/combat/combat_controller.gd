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
signal outcome_decided(next_scene_id: String, victory: bool)

var _combat_data: Dictionary
var _vars: Dictionary
var _panel: CombatPanel

var _player_skill := 0
var _player_stamina := 0
var _player_stamina_max := 0
var _player_luck := 0

var _enemy_skill := 0
var _enemy_name := ""
var _enemy_stamina := 0
var _enemy_stamina_max := 0

var _round := 0
var _pending_round: Dictionary = {}
var _victory := false


func start_hunter(data: Dictionary, vars: Dictionary, panel: CombatPanel, session) -> void:
	var rules: Dictionary = data.d20.duplicate(true)
	rules.victory_next = data.victory_next
	rules.defeat_next = data.defeat_next
	rules.enemy = rules.get("variants",{}).get(vars.get("ennemi",""),rules.enemy)
	var nameplate := EffectRunner.apply_templates(data.enemy_name,vars)
	rules.enemy.name = nameplate
	panel.show_combat(nameplate,vars.pv,vars.pv_max,vars.agilite,vars.force,
		rules.enemy.pv,rules.enemy.pv,rules.enemy.agilite,null,
		StoryArt.texture(data.get("background"),vars),"",
		StoryArt.texture(data.get("player_portrait"),vars),StoryArt.texture(data.get("enemy_portrait"),vars),vars.nom,true)
	var arena := preload("res://scenes/combat/hunter_arena.gd").new()
	arena.panel = panel
	arena.session = session
	arena.duel = preload("res://scripts/combat/hunter_duel.gd").new(vars,rules)
	panel.hunter = arena
	panel._player.hunter_mode = true
	panel._enemy.hunter_mode = true
	panel._stage.add_child(arena)
	panel._stage.move_child(arena,panel._modal.get_index())
	arena.finished.connect(func(target: String):
		if target.is_empty():
			session.story.restart()
		else:
			combat_finished.emit(target))
	arena.start()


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

	_enemy_name = EffectRunner.apply_templates(combat_data["enemy_name"], vars)
	var background := StoryArt.texture(combat_data.get("background"), vars)
	if not background:
		background = StoryArt.texture(combat_data.get("artwork"), vars)
	_panel.show_combat(
		_enemy_name,
		_player_stamina, _player_stamina_max, _player_skill, _player_luck,
		_enemy_stamina, _enemy_stamina_max, _enemy_skill,
		StoryArt.texture(combat_data.get("damage_effect"), vars), background,
		EffectRunner.apply_templates(combat_data.get("opening", ""), vars),
		StoryArt.texture(combat_data.get("player_portrait"), vars),
		StoryArt.texture(combat_data.get("enemy_portrait"), vars),
		EffectRunner.apply_templates(combat_data.get("player_name", "Vous"), vars)
	)


func _on_round_requested() -> void:
	_round += 1


func _on_dice_resolved(player_sum: int, enemy_sum: int) -> void:
	var result := CombatResolver.resolve_round(player_sum, _player_skill, enemy_sum, _enemy_skill)
	var winner: String = result["winner"]
	var damage: int = result["base_damage"]

	if winner == "draw":
		_report_exchange(player_sum,enemy_sum,winner,damage)
	else:
		_panel.strike(1.0 if winner == "player" else -1.0,true,false,
			_report_exchange.bind(player_sum,enemy_sum,winner,damage),damage)


func _report_exchange(player_sum: int, enemy_sum: int, winner: String, damage: int) -> void:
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
	_panel.show_result(_victory, _enemy_name)
	outcome_decided.emit(_next_scene(), _victory)


func _next_scene() -> String:
	return _combat_data["victory_next"] if _victory else _combat_data["defeat_next"]


func _on_result_acknowledged() -> void:
	_panel.open_journal("victoire" if _victory else "défaite",
		_player_stamina_max-_player_stamina,_player_stamina_max,_close_duel)


func _close_duel() -> void:
	_panel.hide_combat()
	combat_finished.emit(_next_scene())
