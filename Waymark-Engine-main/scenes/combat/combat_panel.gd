class_name CombatPanel
extends CanvasLayer

signal journal_requested(outcome: String, wounds: float, resume: Callable)
signal round_requested()
signal dice_resolved(player_sum: int, enemy_sum: int)
signal luck_test_requested(accepted: bool)
signal luck_dice_resolved(luck_sum: int)
signal result_acknowledged()

enum Phase { READY, PLAYER, ENEMY, CHOICE, LUCK, RESULT, WAIT }

const RULES := """[b]Force d’attaque[/b]
Chaque adversaire lance deux dés à six faces et ajoute son habileté. Le plus grand total remporte l’assaut. En cas d’égalité, personne ne reçoit de blessure.

[b]Endurance[/b]
Une blessure coûte deux points d’endurance. À zéro, le combat est terminé.

[b]Chance[/b]
Après une blessure non mortelle, vous pouvez dépenser un point de chance. Si le total des deux dés ne dépasse pas votre chance avant la dépense, le test réussit.

En attaque, la blessure passe à 4 points en cas de réussite et à 1 en cas d’échec. En défense, vous perdez 1 point en cas de réussite et 3 en cas d’échec."""

@onready var _arena: Control = $Arena
@onready var _art: TextureRect = $Arena/Artwork
@onready var _stage: Control = $Arena/Stage
@onready var _round_label: Label = $Arena/Stage/Round
@onready var _player: Duelist = $Arena/Stage/Player
@onready var _enemy: Duelist = $Arena/Stage/Enemy
@onready var _die_a: CombatDie = $Arena/Stage/DieA
@onready var _die_b: CombatDie = $Arena/Stage/DieB
@onready var _caption: Label = $Arena/Stage/Caption
@onready var _status: Label = $Arena/Stage/Status
@onready var _score: Label = $Arena/Stage/Score
@onready var _details: Label = $Arena/Stage/Details
@onready var _odds: Label = $Arena/Stage/Odds
@onready var _action: Button = $Arena/Stage/Action
@onready var _decline: Button = $Arena/Stage/Decline
@onready var _history: Button = $Arena/Stage/History
@onready var _help: Button = $Arena/Stage/Help
@onready var _modal: ColorRect = $Arena/Stage/Modal
@onready var _page: Panel = $Arena/Stage/Page
@onready var _title: Label = $Arena/Stage/Page/Title
@onready var _content: RichTextLabel = $Arena/Stage/Page/Content
@onready var _close: Button = $Arena/Stage/Page/Close
@onready var _summary: Label = $Arena/Stage/Summary

var _phase := Phase.WAIT
var _assault := 0
var _ending := ""
var _landed := 0
var _player_sum := 0
var _history_lines: Array[String] = []
var _delay: Tween
var _entrance: Tween
var intro := preload("res://scenes/combat/duel_intro.gd").new()
var prelude := preload("res://scenes/combat/bell_prelude.gd").new()
var presenting := false
var _strike: Tween
var _impact: Tween
var _return_focus: Control
var _restore_intro := false
var hunter


func _ready() -> void:
	hide()
	_arena.add_child(prelude)
	_arena.add_child(intro)
	_arena.resized.connect(_fit)
	_die_a.pressed.connect(_throw.bind(_die_a))
	_die_b.pressed.connect(_throw.bind(_die_b))
	_die_a.landed.connect(_on_landed)
	_die_b.landed.connect(_on_landed)
	_player.wounded.connect(_flash.bind(-1.0))
	_enemy.wounded.connect(_flash.bind(1.0))
	_action.pressed.connect(_act)
	_decline.pressed.connect(_choose_luck.bind(false))
	_history.pressed.connect(_open_page.bind(false))
	_help.pressed.connect(_open_page.bind(true))
	_close.pressed.connect(_close_page)
	_caption.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART


func _fit() -> void:
	if _arena.size.x < 1 or _arena.size.y < 1:
		return
	var ratio := _arena.size / _stage.size
	_stage.scale = Vector2.ONE * minf(ratio.x,ratio.y)
	var scaled := _stage.size * _stage.scale
	_stage.position = (_arena.size - scaled) * 0.5
	intro.scale = _stage.scale
	intro.position = _stage.position
	_art.material.set_shader_parameter("play_area", scaled / _arena.size)
	prelude.param("play_area", scaled / _arena.size)


# Positive direction attacks from the left. Resolve HP at contact, before recovery.
func strike(direction: float, hit: bool, strong: bool, contact: Callable, damage := 0, critical := false) -> void:
	if _strike:
		_strike.kill()
	var target := _enemy if direction > 0 else _player
	var intensity := clampf(2.5 * damage / maxi(1,target._max_hp),0.0,1.0)
	if strong: intensity = maxf(0.65,intensity)
	if critical: intensity = 1.0
	var strength := 0.88 + 0.54*intensity
	var attacker := Vector3.RIGHT if direction > 0 else Vector3.UP
	var defender := Vector3.DOWN if direction > 0 else Vector3.LEFT
	var thrust := attacker * strength
	thrust.z = direction
	var prop := "shader_parameter/motion"
	_strike = create_tween().set_trans(Tween.TRANS_CUBIC)
	_strike.tween_property(_art.material,prop,-thrust*0.022,0.14*strength).from(Vector3.ZERO).set_ease(Tween.EASE_OUT)
	var reach := thrust*0.092
	reach.z = direction
	if not hit:
		reach += defender*0.055
	_strike.tween_property(_art.material,prop,reach,0.095).set_ease(Tween.EASE_IN)
	if hit:
		_strike.tween_callback(target.prepare_impact.bind(intensity,critical))
	_strike.tween_callback(contact)
	if hit:
		var recoil := reach+defender*(0.016+0.053*intensity)
		_strike.tween_property(_art.material,prop,recoil,0.105 if critical else 0.058).set_ease(Tween.EASE_OUT)
		if intensity >= 0.6:
			_strike.parallel().tween_method(_shake.bind(intensity),0.0,1.0,0.18)
		_strike.tween_interval(0.14 if critical else 0.035+0.05*intensity)
	_strike.tween_property(_art.material,prop,Vector3.ZERO,0.33).set_ease(Tween.EASE_OUT)


func _shake(t: float, intensity: float) -> void:
	var offset := Vector2(sin(t*TAU*3),sin(t*TAU*2)*0.55)
	_art.material.set_shader_parameter("tremor",offset*intensity*(1.0-t)*0.006)


func _flash(side: float) -> void:
	if hunter: return
	if _impact:
		_impact.kill()
	_impact = create_tween()
	_impact.tween_property(_art.material,"shader_parameter/impact",0.0,0.42).from(side).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)


func show_combat(
	enemy_name: String,
	player_stamina: int, player_stamina_max: int, player_skill: int, player_luck: int,
	enemy_stamina: int, enemy_stamina_max: int, enemy_skill: int,
	damage_effect_texture: Texture2D = null, artwork: Texture2D = null,
	opening: String = "", player_portrait: Texture2D = null,
	enemy_portrait: Texture2D = null, player_name: String = "Vous", hunter_duel := false
) -> void:
	hide_combat()
	_assault = 0
	_ending = ""
	_history_lines.clear()
	_player.setup(player_name,player_stamina,player_stamina_max,player_skill,player_luck,damage_effect_texture)
	_enemy.setup(enemy_name,enemy_stamina,enemy_stamina_max,enemy_skill,0,damage_effect_texture)
	_art.texture = artwork if artwork else GradientTexture1D.new()
	_art.material.set_shader_parameter("illustrated",artwork != null)
	_set_portrait("player", player_portrait)
	_art.material.set_shader_parameter("wounded",false)
	var hunter_art := player_portrait != null and player_portrait.resource_path == "res://assets/karn/chasseur_duel.png"
	_art.material.set_shader_parameter("wounded_portrait",preload("res://assets/karn/chasseur_blesse.png") if hunter_art else player_portrait)
	_set_portrait("enemy", enemy_portrait)
	_summary.text = opening if opening != "" else "Le duel commence."
	_history_lines.append(_summary.text)
	show()
	_fit()
	_next_round()
	if not hunter_duel:
		present()


func present() -> void:
	if DisplayServer.get_name() == "headless" or (hunter and hunter.effects.reduced()):
		if hunter: hunter.begin_turn()
		return
	presenting = true
	_stage.mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_DISABLED
	_stage.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	intro.begin(_player._title,_enemy._title,hunter != null)
	if hunter and hunter.duel.config.get("strike","blade") == "bell":
		prelude.begin(_art.texture,_art.material.get_shader_parameter("enemy_portrait"),_art.material.get_shader_parameter("play_area"))
		_bell_frame(0.0)
		if hunter.session: hunter.session._play(hunter.session.sound,"res://assets/karn/sons/entree_sonneur.wav")
		_entrance = create_tween()
		_entrance.tween_method(_bell_frame,0.0,prelude.DURATION,prelude.DURATION)
		_entrance.tween_callback(_finish_intro)
		return
	_intro_frame(0.0)
	_entrance = create_tween().set_speed_scale(intro.PLAYBACK_SPEED)
	_entrance.tween_method(_intro_frame,0.0,intro.DURATION,intro.DURATION)
	_entrance.tween_callback(_finish_intro)


func _intro_frame(seconds: float) -> void:
	_art.material.set_shader_parameter("entrance",seconds)
	_arena.modulate.a = smoothstep(0,0.13,seconds)
	var progress := smoothstep(1.24,1.66,seconds)
	_stage.modulate.a = progress
	if hunter:
		hunter.modulate.a = smoothstep(1.42,1.72,seconds)
	_stage.position.y = intro.position.y+36.0*(1-progress)*_stage.scale.y
	$Arena/Atmosphere.modulate.a = progress
	intro.advance(seconds)


func _bell_frame(seconds: float) -> void:
	prelude.advance(seconds)
	intro.echo = maxf(-8.0,prelude.echo())
	intro.spark_time = prelude.spark_time()
	_intro_frame(maxf(0.0,prelude.fire_time(seconds)))
	_arena.modulate.a = smoothstep(0,0.35,seconds)


# The toll keeps ringing over the first turn, unless the player cuts it short.
func _hush() -> void:
	if hunter and hunter.session: hunter.session.sound.stop()


func _reset_intro() -> void:
	presenting = false
	prelude.hide()
	_art.material.set_shader_parameter("entrance",-1.0)
	_stage.position = intro.position
	_stage.mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_INHERITED
	_stage.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
	_stage.modulate.a = 1.0
	if hunter: hunter.modulate.a = 1.0
	_arena.modulate.a = 1.0
	$Arena/Atmosphere.modulate.a = 1.0


func _finish_intro() -> void:
	if not presenting: return
	intro.advance(intro.DURATION)
	_reset_intro()
	if hunter:
		hunter.begin_turn()
	else:
		intro.hide()


func _set_portrait(side: String, portrait: Texture2D) -> void:
	_art.material.set_shader_parameter(side + "_portrait", portrait)
	var extent := Vector2.ZERO
	if portrait:
		var pixels := portrait.get_size()
		# Contain in each outer third, preserving the original proportions.
		extent = pixels * minf(480.0 / pixels.x, 720.0 / pixels.y) / _stage.size
	_art.material.set_shader_parameter(side + "_extent", extent)


func hide_combat() -> void:
	intro.hide()
	if hunter and hunter.session:
		var stream = hunter.session.sound.stream
		if stream and stream.resource_path == "res://assets/karn/sons/entree_sonneur.wav":
			_hush()
	if presenting:
		_reset_intro()
	if hunter:
		hunter.effects.dispose()
		hunter.hide()
		hunter.queue_free()
		hunter = null
		_player.hunter_mode = false
		_enemy.hunter_mode = false
		for node in [_caption,_summary,_round_label,_history,_help]:
			node.show()
		_art.material.set_shader_parameter("standing",1)
		_art.material.set_shader_parameter("poised",0.0)
	if _delay:
		_delay.kill()
	if _entrance:
		_entrance.kill()
	if _strike:
		_strike.kill()
	_art.material.set_shader_parameter("tremor",Vector2.ZERO)
	_art.material.set_shader_parameter("motion",Vector3.ZERO)
	if _impact:
		_impact.kill()
	_art.material.set_shader_parameter("impact",0.0)
	_art.material.set_shader_parameter("defeated",0.0)
	_stage.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
	_die_a.reset(5)
	_die_b.reset(3)
	_phase = Phase.WAIT
	_page.hide()
	_modal.hide()
	hide()


func _next_round() -> void:
	_phase = Phase.READY
	_landed = 0
	_assault += 1
	_round_label.text = "Assaut %d" % _assault
	_status.text = ""
	_odds.text = ""
	_score.text = ""
	_details.text = ""
	_caption.text = "2 dés + %d d’habileté" % _player.skill
	_show_dice(true)
	for die in [_die_a,_die_b]:
		die.set_available(true)
	_action.text = "Lancer les dés"
	_action.show()
	_decline.hide()


func _act() -> void:
	match _phase:
		Phase.READY, Phase.PLAYER:
			for die in [_die_a,_die_b]:
				if not die.disabled:
					_throw(die)
		Phase.CHOICE:
			_choose_luck(true)
		Phase.RESULT:
			_phase = Phase.WAIT
			result_acknowledged.emit()


func _throw(die: CombatDie) -> void:
	if _phase == Phase.READY:
		_phase = Phase.PLAYER
		round_requested.emit()
	if _phase != Phase.PLAYER or die.disabled:
		return
	die.roll()
	_action.visible = not (_die_a.disabled and _die_b.disabled)
	_action.text = "Lancer le dernier dé"
	_caption.text = "Votre attaque"


func _show_dice(active: bool) -> void:
	_die_a.visible = active
	_die_b.visible = active


func _roll_pair() -> void:
	_show_dice(true)
	_die_a.roll()
	_die_b.roll()


func _after(seconds: float, callback: Callable) -> void:
	_delay = create_tween()
	_delay.tween_interval(seconds)
	_delay.tween_callback(callback)


func _on_landed() -> void:
	_landed += 1
	if _landed < 2:
		return
	_landed = 0
	var total := _die_a.value + _die_b.value
	match _phase:
		Phase.PLAYER:
			_player_sum = total
			_caption.text = "Votre attaque   %d + %d = %d" % [total,_player.skill,total+_player.skill]
			_after(0.75,_enemy_turn)
		Phase.ENEMY:
			_caption.text = "Attaque adverse   %d + %d = %d" % [total,_enemy.skill,total+_enemy.skill]
			_after(0.78,dice_resolved.emit.bind(_player_sum,total))
		Phase.LUCK:
			_caption.text = "Jet de chance   %d sur %d" % [total,_player.luck]
			_after(0.65,luck_dice_resolved.emit.bind(total))


func _enemy_turn() -> void:
	_phase = Phase.ENEMY
	_status.text = "Votre attaque   %d" % (_player_sum+_player.skill)
	_caption.text = "Attaque adverse"
	_roll_pair()


func report_round(round_number: int, player_total: int, enemy_total: int, winner: String, damage: int, player_stamina: int, enemy_stamina: int) -> void:
	_phase = Phase.WAIT
	_show_dice(false)
	_player.update_hp(player_stamina)
	_enemy.update_hp(enemy_stamina)
	_score.text = "%d   ·   %d" % [player_total,enemy_total]
	_details.text = "Vous                       Adversaire"
	match winner:
		"player":
			_status.text = "Assaut remporté"
			_summary.text = "Votre adversaire perd %d points d’endurance." % damage
		"enemy":
			_status.text = "Assaut perdu"
			_summary.text = "Vous perdez %d points d’endurance." % damage
		_:
			_status.text = "Égalité"
			_summary.text = "Les lames s’entrechoquent. Aucune blessure."
	_caption.text = ""
	_history_lines.push_front("Assaut %d   ·   Vous %d  /  Adversaire %d\n%s" % [round_number,player_total,enemy_total,_summary.text])


func offer_luck_test(won_round: bool) -> void:
	_phase = Phase.CHOICE
	_caption.text = "Infligez 4 dégâts ou 1 en cas d’échec." if won_round else "Subissez 1 dégât ou 3 en cas d’échec."
	_odds.text = "%d %% de réussite    ·    Coût : 1 chance" % CombatResolver.luck_percent(_player.luck)
	_action.text = "Tenter la chance"
	_action.show()
	_decline.show()


func _choose_luck(accepted: bool) -> void:
	if _phase != Phase.CHOICE:
		return
	if accepted:
		_phase = Phase.WAIT
	_action.hide()
	_decline.hide()
	luck_test_requested.emit(accepted)


func play_luck_dice() -> void:
	_phase = Phase.LUCK
	_score.text = ""
	_details.text = ""
	_odds.text = ""
	_status.text = ""
	_caption.text = "Test de chance   ·   2 dés ≤ %d" % _player.luck
	_roll_pair()


func report_luck_result(lucky: bool, adjusted_damage: int, player_stamina: int, enemy_stamina: int, player_luck: int, tester_won_round: bool) -> void:
	_phase = Phase.WAIT
	_player.luck = player_luck
	_player.update_hp(player_stamina)
	_enemy.update_hp(enemy_stamina)
	_status.text = "Chance favorable" if lucky else "Chance défavorable"
	var target := "infligé" if tester_won_round else "reçu"
	var wound := "1 dégât %s" % target if adjusted_damage == 1 else "%d dégâts %ss" % [adjusted_damage,target]
	_summary.text = "%s   ·   %s au total." % [_status.text,wound]
	_history_lines[0] += "\n" + _summary.text


func ready_for_next_round() -> void:
	var declined := _phase == Phase.CHOICE
	_phase = Phase.WAIT
	_after(0.32 if declined else 1.25,_next_round)


func open_journal(outcome: String, lost: int, maximum: int, resume: Callable) -> void:
	if journal_requested.get_connections().is_empty():
		resume.call()
		return
	hide()
	journal_requested.emit(outcome,clampf(float(lost)/maxi(1,maximum),0.0,1.0),resume)


func show_result(victory: bool, enemy_name: String) -> void:
	_phase = Phase.WAIT
	_after(1.2,_display_result.bind(victory,enemy_name))


func set_ending(title: String) -> void:
	_ending = title


func _display_result(victory: bool, enemy_name: String) -> void:
	_phase = Phase.RESULT
	create_tween().tween_property(_art.material,"shader_parameter/defeated",1.0 if victory else -1.0,0.46)
	_show_dice(false)
	_status.text = ""
	_score.text = "Victoire" if victory else "Défaite"
	_details.text = "En %d assaut%s" % [_assault,"s" if _assault>1 else ""]
	_caption.text = "Vous avez vaincu votre adversaire." if victory else "Votre endurance est épuisée."
	_history_lines.push_front("%s   ·   %s" % [_score.text,enemy_name])
	if not _ending.is_empty():
		_caption.text = _ending
	_action.text = "Ouvrir le carnet"
	_action.show()


func _open_page(rules: bool) -> void:
	if presenting: return
	if hunter:
		if hunter.effects.stroke and hunter.effects.stroke.is_running(): hunter.effects.stroke.pause()
		hunter.die.process_mode = Node.PROCESS_MODE_DISABLED
	_restore_intro = intro.visible
	intro.hide()
	if _delay and _delay.is_running():
		_delay.pause()
	_return_focus = get_viewport().gui_get_focus_owner()
	_stage.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_ENABLED
	_modal.show()
	_page.show()
	_title.text = "Règles du duel" if rules else "Journal du combat"
	_content.bbcode_enabled = rules
	_content.text = (hunter.rules_text() if hunter else RULES) if rules else "\n\n".join(_history_lines)
	_content.scroll_to_line(0)
	_close.grab_focus()


func _close_page() -> void:
	if hunter:
		hunter.die.process_mode = Node.PROCESS_MODE_INHERIT
		if hunter.effects.stroke and hunter.effects.stroke.is_valid(): hunter.effects.stroke.play()
	if _restore_intro and hunter and intro.finished and not hunter.effects.reduced() and not hunter.effects.warning and not hunter.effects.active_stroke and not hunter.die.visible and hunter.duel.hero.pv>0 and hunter.duel.foe.pv>0:
		intro.show()
	if _delay and _delay.is_valid() and not _delay.is_running():
		_delay.play()
	_modal.hide()
	_page.hide()
	_stage.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
	if is_instance_valid(_return_focus) and _return_focus.is_visible_in_tree():
		_return_focus.grab_focus()


func _input(event: InputEvent) -> void:
	if not visible or not event.is_pressed():
		return
	if presenting:
		if event.is_action_pressed("ui_accept") or (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT):
			_entrance.kill()
			if prelude.visible: _hush()
			_finish_intro()
		get_viewport().set_input_as_handled()
		return
	if hunter and not _page.visible and (hunter.effects.warning or hunter.effects.finishing):
		if event.is_action_pressed("ui_accept") or (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT):
			if _history.is_visible_in_tree() and not hunter.effects.finishing and event is InputEventMouseButton:
				if _history.get_global_rect().has_point(event.position) or _help.get_global_rect().has_point(event.position): return
			hunter.effects.skip()
			get_viewport().set_input_as_handled()
		return
	if _page.visible and event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_close_page()
	elif not _page.visible and event.is_action_pressed("ui_accept") and not get_viewport().gui_get_focus_owner():
		get_viewport().set_input_as_handled()
		if _action.visible:
			_act()
