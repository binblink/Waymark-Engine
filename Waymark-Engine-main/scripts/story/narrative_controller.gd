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
const HunterCheck = preload("res://scenes/book/hunter_check.gd")
var _journal_resume := Callable()
var _ending_in_combat := false
var session
var preview_id := ""
var preview_state := {}
var _creator
var _progress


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
	_combat_panel.journal_requested.connect(_open_journal)

	_book.choice_selected.connect(_on_choice_selected)
	_dice_roller.dice_rolled.connect(_on_dice_rolled)
	_validation_dialog.continue_pressed.connect(restart)
	_end_screen.restart_pressed.connect(restart)
	if StoryLoader.settings.get("journal") == "karn":
		_end_screen.use_karn_theme()
	if session:
		_end_screen.load_requested.connect(session.open_load)
		_end_screen.return_requested.connect(session.return_to_choice)
	_combat_controller.combat_finished.connect(_on_combat_finished)
	_combat_controller.outcome_decided.connect(_on_outcome_decided)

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


func show_title() -> void:
	_journal_resume = Callable()
	if _combat_panel.hunter:
		_combat_panel.hide_combat()
	_clear_progress()
	if _creator:
		_creator.hide()
		_creator.queue_free()
		_creator = null
	_end_screen.hide()
	_book.hide()
	session.reset_run()
	flags.clear()
	vars.clear()
	session.title_screen.present()
	session.play_title_ambience()


func restart() -> void:
	_clear_progress()
	if session:
		session.reset_run()
	flags.clear()
	vars.clear()
	vars.merge(StoryLoader.get_initial_vars())
	if preview_id.is_empty() and StoryLoader.settings.get("character_creation", false):
		_book.hide()
		_end_screen.hide()
		if session:
			session.shortcut.visible = session.options.get("journal") == "karn"
			session.ledger.hide()
		if not _creator:
			_creator = preload("res://scenes/book/character_creator.gd").new()
			_creator.custom_unlocked = session != null and session.has_custom_profile()
			_book.get_parent().add_child(_creator)
			_creator.completed.connect(_on_created)
			if session and not session.title_screen and session.has_saves():
				if session.has_auto():
					_creator.button(275,734,410,"Reprendre la partie",session.resume_auto,true)
				_creator.button(880,734,430,"Charger une sauvegarde",session.open_load)
		return
	if not preview_id.is_empty():
		if preview_state.is_empty():
			vars.merge(StoryLoader.settings.get("preview_vars", {}), true)
		else:
			flags = preview_state.flags.duplicate(true)
			vars.merge(preview_state.vars.duplicate(true), true)
	_play_scene(preview_id if preview_id != "" else StoryLoader.get_start_scene())


func _on_created(data: Dictionary) -> void:
	if session:
		session.request_creation(data)
	else:
		_start_character(data)


func _start_character(data: Dictionary) -> void:
	vars.merge(data, true)
	_creator.hide()
	_creator.queue_free()
	_creator = null
	var target: String = StoryLoader.settings.get("after_creation", StoryLoader.get_start_scene())
	_play_scene(target if StoryLoader.has_scene(target) else StoryLoader.get_start_scene())


func restore(data: Dictionary) -> void:
	if not StoryLoader.has_scene(data.get("scene","")) or not data.get("vars") is Dictionary or not data.get("flags") is Dictionary:
		return
	if _creator:
		_creator.hide()
		_creator.queue_free()
		_creator = null
	_end_screen.hide()
	vars = data.vars
	flags = data.flags
	if session:
		session.restore_reading(data)
		session.restore_journal(data)
	_play_scene(data.scene)


func get_current_scene_id() -> String:
	return _current_scene_id


func select_choice(index: int) -> void:
	if _creator or _progress:
		return
	if session and session.blocked():
		return
	if _combat_panel.visible or _end_screen.visible or _validation_dialog.visible:
		return

	if _journal_resume.is_valid():
		var resume := _journal_resume
		_journal_resume = Callable()
		resume.call()
		if _combat_panel.visible:
			_book.hide()
		return

	if _in_continue_mode and _current_choices.is_empty():
		if session and _current_scene_id == "i1_reveil_cloches" and _continue_next == "i1_palier":
			session._change(_play_scene.bind(_continue_next),false,PageFlipPanel.reduced_motion)
			return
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
	if _hunter_check(choice):
		_pending_roll = choice.roll
		if HunterCheck.automatic(choice.roll,vars):
			_finish_check(true,0,choice)
			return
		var check := HunterCheck.new()
		check.die.mixer = session.sound
		check.roll = choice.roll
		check.data = vars.duplicate(true) if choice.roll.get("practice",false) else vars
		check.resolved.connect(_finish_check.bind(choice),CONNECT_ONE_SHOT)
		session.add_child(check)
		return

	EffectRunner.apply_effects(choice.get("effects", []), vars, flags)
	if not str(choice.get("flag","")).is_empty():
		flags[choice["flag"]] = true
	if choice.has("roll"):
		var parsed := DiceRollResolver.parse_dice_notation(choice.roll.dice)
		_dice_roller.max_value = parsed.sides
		_dice_roller.min_value = 1
		_pending_roll = choice["roll"]
		_dice_roller.visible = true
		_dice_roller.prompt()
		return

	_play_scene(choice.get("next", ""))


func _hunter_check(choice: Dictionary) -> bool:
	return vars.has("profil") and choice.get("roll",{}).get("dice","") == "1d20" and session != null


func _finish_check(success: bool, face: int, choice: Dictionary) -> void:
	var roll := _pending_roll
	_pending_roll = {}
	EffectRunner.apply_effects(choice.get("effects",[]),vars, flags)
	if choice.get("flag","") != "":
		flags[choice.flag] = true
	var branch := "success" if success else "failure"
	EffectRunner.apply_effects(roll.get(branch+"_effects",[]),vars, flags)
	if face in [1,20]:
		EffectRunner.apply_effects(roll.get("critical_"+branch+"_effects",[]),vars, flags)
	_play_scene(roll[branch+"_next"])


func _on_choice_selected(index: int) -> void:
	select_choice(index)


## A simple ending can share the duel's result screen. Keep the dedicated
## screen for rewards, stat summaries, or endings that reverse the outcome.
func _on_outcome_decided(next_scene_id: String, victory: bool) -> void:
	var ending = StoryLoader.get_scene(next_scene_id).get("end")
	if not ending is Dictionary or ending.get("type") != ("victory" if victory else "death"):
		return
	if ending.has("rewards") or ending.has("effects_summary_vars"):
		return
	var title: String = ending.get("title", "")
	if not title.is_empty() and title.length() <= 38:
		_ending_in_combat = true
		_combat_panel.set_ending(title)


func _open_journal(outcome: String, wounds: float, resume: Callable) -> void:
	var combat: Dictionary = StoryLoader.get_scene(_current_scene_id).get("combat",{})
	_journal_resume = resume
	_book.show()
	if _book._layout.has_method("journal_paper"):
		_book._layout.journal_paper()
	if outcome == "mort":
		var fatal_text: String = combat.get("d20",{}).get("death_text","")
		if not fatal_text.is_empty():
			_book.set_headings("","","")
			_book.set_page(fatal_text,[])
			return
		var defeat := StoryLoader.get_scene(combat.get("defeat_next",""))
		if defeat.get("end",{}).get("narrate",false):
			_book.set_headings("","","")
			_book.set_page(_resolve_text(defeat.text),[])
			return
	_book.set_headings("Carnet de chasse","De ma main",_combat_panel._enemy._title)
	var finish: String = _combat_panel.hunter.finishing_move if _combat_panel.hunter else ""
	var entry := _journal_entry(outcome,wounds,combat.get("journal_enemy",vars.get("ennemi","")),finish)
	if outcome == "victoire" and combat.has("victory_note"):
		entry = EffectRunner.apply_templates(combat.victory_note,vars)
	_book.set_page(entry,[],
		StoryArt.texture(combat.get("background",combat.get("artwork")),vars),
		StoryArt.texture(combat.get("enemy_portrait"),vars),wounds)


static func _journal_entry(outcome: String, wounds: float, enemy := "", finish := "") -> String:
	if outcome == "mort":
		return "Je n’arrive plus à tenir la plume. Si quelqu’un trouve ce carnet…"
	var lines := {
		"victoire":"J’ai eu le dernier mot.",
		"défaite":"J’ai repris connaissance avec de la terre plein la bouche.",
		"Fuite":"J’ai couru jusqu’à ne plus entendre que mes propres pas.",
		"Corrompre":"J’ai acheté mon passage. Je déteste payer pour une route qui ne mène à rien de bon.",
		"Reddition":"J’ai accepté sa reddition.",
		"Persuader":"J’ai trouvé les mots pour qu’on en reste là.",
		"Intimider":"J’ai bluffé. Pour une fois, ça a suffi."
	}
	if enemy == "boar":
		lines.défaite = "Je lui ai laissé la route et pris le fossé."
	if outcome == "victoire":
		if enemy == "boar":
			lines.victoire = "Je me suis battu avec un sanglier pour une route que personne ne veut prendre."
		elif enemy == "wolves":
			lines.victoire = "Le second a bondi avant que le premier touche terre."
		elif finish == "riposte":
			lines.victoire = "J’ai laissé le loup bondir avant de frapper." if enemy == "wolf" else "J’ai attendu l’ouverture et frappé en retour."
		elif enemy == "wolf":
			lines.victoire = "J’ai senti son souffle sur ma joue avant que le loup ne tombe."
		elif enemy == "goblin":
			lines.victoire = "Le gobelin ne souriait plus quand j’ai rengainé."
		elif finish == "critique":
			lines.victoire = "Ma lame a trouvé la faille."
	if wounds == 0.0:
		match outcome:
			"victoire": return lines.victoire + " Pas une goutte de ce sang n’est à moi."
			"Fuite": return "J’ai sauvé ma peau. Mon orgueil s’en remettra."
			_: return lines[outcome]
	var first: String = lines[outcome].get_slice(".",0)
	if wounds < 0.25:
		return first + ". Ça saigne juste assez pour tacher ces pages."
	if wounds < 0.55:
		return first + ". J’ai dû déchirer ma chemise pour serrer la plaie."
	return first + ". Le sang traverse déjà le deuxième bandage."


func _on_combat_finished(next_scene_id: String) -> void:
	if _ending_in_combat:
		_ending_in_combat = false
		restart()
	else:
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
		EffectRunner.apply_effects(roll.get("success_effects", []), vars, flags)
		_play_scene(roll.get("success_next", ""))
	else:
		EffectRunner.apply_effects(roll.get("failure_effects", []), vars, flags)
		_play_scene(roll.get("failure_next", ""))


func _clear_progress() -> void:
	if _progress:
		_progress.hide()
		_progress.queue_free()
		_progress = null


func _play_scene(scene_id: String) -> void:
	_clear_progress()
	_current_scene_id = scene_id
	var scene: Dictionary = StoryLoader.get_scene(scene_id)
	if scene_id == "i1_palier" and session and session.demo:
		scene = {"id":scene_id,"end":{"type":"chapter","eyebrow":"FIN DE LA DÉMO","title":"Les Cloches de Karn"}}
	if scene.has("advancement") and vars.has("profil"):
		var chapter := int(scene.advancement)
		var transition: Dictionary = scene.choices[0]
		if vars.get("palier",0) >= chapter:
			_play_scene(transition.next)
			return
		_book.hide()
		_progress = preload("res://scenes/book/chapter_progress.gd").new()
		_progress.data = vars
		_progress.chapter = chapter
		_progress.hint = transition.get("hint","")
		_progress.confirmed.connect(func(scores: Dictionary):
			if session: session.finish_chapter(chapter)
			vars.merge(scores,true)
			EffectRunner.apply_effects(transition.get("effects",[]),vars, flags)
			_play_scene(transition.next)
		, CONNECT_ONE_SHOT)
		_book.get_parent().add_child(_progress)
	if session:
		session.enter(scene)
	if _progress:
		return

	if scene.get("end", null) != null:
		_book.hide()
		if session:
			session.record_completion(scene.end)
			_end_screen.set_actions(session.can_return(scene.end),session.has_saves())
			_end_screen.seen = session.endings_seen()
		_end_screen.show_end(scene["end"], vars)
		return

	if scene.has("combat"):
		_book.hide()
		if scene.combat.has("d20") and vars.has("profil"):
			_combat_controller.start_hunter(scene.combat,vars,_combat_panel,session)
			return
		_combat_controller.start_combat(scene["combat"], vars, _combat_panel)
		return

	_render_reading(scene)


func refresh_reading() -> void:
	var scene := StoryLoader.get_scene(_current_scene_id)
	if _book.visible and not scene.has("combat") and not scene.has("end"):
		if session:
			session._save_reading()
			var offset := maxi(0,_book.next_spread()-session.first_spread-1)
			_book.begin_scene(session.first_spread,true)
			_render_reading(scene)
			_book.restore_offset(offset)
		else:
			_render_reading(scene)


func _render_reading(scene: Dictionary) -> void:
	_book.show()
	var text := _resolve_text(scene.get("text", ""))
	# A short lead-in can share the next reading scene's text and choices.
	# Keep the original id for saves and never mutate the loaded scenes.
	if scene.get("join_next",false):
		var choices_only := bool(scene.get("choices_only",false))
		scene = StoryLoader.get_scene(scene.next)
		if not choices_only:
			text += "\n\n" + _resolve_text(scene.text)
	if scene.has("compare_weapon"):
		const Duel = preload("res://scripts/combat/hunter_duel.gd")
		text = text.format({
			"degats_actuels": Duel.weapon_damage(vars.force, vars.arme),
			"degats_offre": Duel.weapon_damage(vars.force, scene.compare_weapon)
		})
	if scene.has("wounded_tip") and vars.pv < vars.pv_max and vars.get("potions",0)>0:
		text += "\n" + scene.wounded_tip
	var illustration := StoryArt.texture(scene.get("illustration"), vars)
	var character := StoryArt.texture(scene.get("character"), vars)
	var handwritten := ""
	if scene.has("handwritten_line"):
		handwritten = text.get_slice("\n",int(scene.handwritten_line))
	var block := int(scene.get("handwritten",-1))
	if block >= 0 and scene.text is Array and block < scene.text.size() and scene.text[block] is String:
		handwritten = EffectRunner.apply_templates(scene.text[block],vars)
	_book.set_plate(
		EffectRunner.apply_templates(scene.get("inscription", ""), vars),
		EffectRunner.apply_templates(scene.get("signature", ""), vars),
		EffectRunner.apply_templates(scene.get("title_plate", ""), vars),
		scene.get("ink_on_paper", false), scene.get("flip_illustration", false), handwritten, scene.get("decision_plate",false),scene.get("compare_ink",false))
	if scene.has("winch"):
		_book.set_winch(scene.winch,session.blocked,session.ring_winch)
	_book.set_headings(
		EffectRunner.apply_templates(scene.get("chapter", ""), vars),
		EffectRunner.apply_templates(scene.get("heading", StoryLoader.get_title()), vars),
		EffectRunner.apply_templates(scene.get("caption", ""), vars)
	)

	var raw_choices: Array = scene.get("choices", [])
	_current_choices = []
	for choice in raw_choices:
		if ConditionEvaluator.is_visible(choice, flags, vars):
			_current_choices.append(choice)

	var single_turn := _current_choices.size() == 1 and bool(_current_choices[0].get("turn_page", scene.get("turn_page",false)))
	if _current_choices.is_empty() or single_turn:
		_in_continue_mode = true
		_continue_next = scene.get("next", "")
		_book.set_page(text, [], illustration, character)
	else:
		_in_continue_mode = false
		var choice_labels: Array[String] = []
		for choice in _current_choices:
			var prefix := HunterCheck.prefix(choice.roll,vars) if _hunter_check(choice) else ""
			var title := prefix + EffectRunner.apply_templates(choice.get("text", ""), vars)
			if choice.get("icon","") == "skull": title = "[skull]"+title
			var hint := EffectRunner.apply_templates(choice.get("hint", ""), vars)
			if choice.has("hint_if_available") and not _current_choices.any(func(other): return other.get("next","") == choice.hint_if_available):
				hint = ""
			if vars.get("pv_max",0)>0 and vars.get("pv",0)*4<=vars.pv_max:
				var target := StoryLoader.get_scene(choice.get("next",""))
				if target.get("combat",{}).get("d20",{}).has("death_text"):
					hint = "Gravement blessé · défaite mortelle"
			choice_labels.append(title if hint.is_empty() else title + "\n" + hint)
		if scene.has("atlas") and _book.show_atlas(scene.atlas, _current_choices, vars):
			return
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
