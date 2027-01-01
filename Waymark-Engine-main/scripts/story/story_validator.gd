class_name StoryValidator
extends RefCounted

## Ported pattern from Maeve's dialogue_loader.gd _validate() — flat
## errors/warnings arrays, "[scene_id] choice[i]" context labels. Field
## names are renamed for Waymark's schema but the overall shape (and the
## errors-vs-warnings distinction) is the same.

const VALID_CONDITION_OPS := ["eq", "neq", "gt", "gte", "lt", "lte"]
const VALID_EFFECT_OPS := ["set", "add", "sub"]


static func validate(scenes: Dictionary, start_scene: String, load_errors: Array) -> Dictionary:
	var errors: Array[String] = []
	var warnings: Array[String] = []
	errors.append_array(load_errors)

	var flags_set := {}
	for id in scenes:
		var scene: Dictionary = scenes[id]
		for choice in scene.get("choices", []):
			if choice.has("flag"):
				flags_set[choice["flag"]] = true

	if start_scene == "" or not scenes.has(start_scene):
		errors.append("start_scene '%s' introuvable." % start_scene)

	for id in scenes:
		var scene: Dictionary = scenes[id]
		var ctx := "[%s]" % id
		for key in ["illustration", "character", "heading", "chapter", "caption"]:
			if scene.has(key) and not scene[key] is String and not (key in ["illustration", "character"] and scene[key] == null):
				errors.append("%s '%s' doit être une chaîne." % [ctx, key])

		if scene.has("choices") and not (scene["choices"] as Array).is_empty() and scene.has("end"):
			warnings.append("%s a à la fois 'choices' et 'end'." % ctx)

		if scene.has("combat") and (scene.has("end") or (scene.has("choices") and not (scene["choices"] as Array).is_empty())):
			warnings.append("%s a à la fois 'combat' et 'choices'/'end'." % ctx)

		if scene.has("combat"):
			_check_combat_field(scene["combat"], ctx, scenes, errors)

		var has_choices: bool = scene.has("choices") and not (scene["choices"] as Array).is_empty()
		if scene.get("join_next",false):
			var tail: Dictionary = scenes.get(scene.get("next",""),{})
			if has_choices or tail.get("choices",[]).is_empty() or tail.has("combat") or tail.has("end") or tail.has("advancement") or tail.has("atlas") or tail.has("join_next"):
				errors.append("%s: join_next exige une transition simple vers une scène de lecture avec choix." % ctx)

		if not has_choices and not scene.has("end") and not scene.has("combat"):
			if not scene.has("next"):
				warnings.append("%s n'a ni choix, ni 'next', ni 'end' — impasse." % ctx)
			elif not scenes.has(scene["next"]):
				errors.append("%s: 'next' de scène pointe vers '%s', introuvable." % [ctx, scene["next"]])

		for i in scene.get("choices", []).size():
			var choice: Dictionary = scene["choices"][i]
			var choice_ctx := "%s choice[%d]" % [ctx, i]

			_check_condition_field(choice.get("condition", null), choice_ctx, errors)
			_check_effects_field(choice.get("effects", []), choice_ctx, errors)

			var has_next := choice.has("next")
			var has_roll := choice.has("roll")

			if has_next and has_roll:
				errors.append("%s a à la fois 'next' et 'roll'." % choice_ctx)
			elif has_next:
				if not scenes.has(choice["next"]):
					errors.append("%s: 'next' pointe vers '%s', introuvable." % [choice_ctx, choice["next"]])
			elif has_roll:
				_check_roll_field(choice["roll"], choice_ctx, scenes, errors, warnings)
			else:
				warnings.append("%s n'a ni 'next' ni 'roll'." % choice_ctx)

			if choice.has("requires_flag"):
				var rf = choice["requires_flag"]
				var flag_list: Array = rf if rf is Array else [rf]
				for f in flag_list:
					if not flags_set.has(f):
						warnings.append("%s: requires_flag '%s' n'est jamais posé par aucun choix." % [choice_ctx, f])

	return {"errors": errors, "warnings": warnings}


static func _check_roll_field(roll: Dictionary, ctx: String, scenes: Dictionary, errors: Array[String], warnings: Array[String]) -> void:
	if not roll.has("success_next") or not roll.has("failure_next"):
		errors.append("%s: 'roll' nécessite 'success_next' et 'failure_next'." % ctx)
	else:
		if not scenes.has(roll["success_next"]):
			errors.append("%s: 'roll.success_next' pointe vers '%s', introuvable." % [ctx, roll["success_next"]])
		if not scenes.has(roll["failure_next"]):
			errors.append("%s: 'roll.failure_next' pointe vers '%s', introuvable." % [ctx, roll["failure_next"]])

	var dice = roll.get("dice", "")
	var parsed := DiceRollResolver.parse_dice_notation(dice)
	if parsed.is_empty():
		errors.append("%s: notation de dé invalide '%s'." % [ctx, dice])
	elif not DiceRollResolver.is_single_die(parsed) or parsed.sides < 2:
		errors.append("%s: utilisez un dé unique de deux faces ou plus." % ctx)

	_check_effects_field(roll.get("success_effects", []), ctx, errors)
	_check_effects_field(roll.get("failure_effects", []), ctx, errors)
	_check_effects_field(roll.get("critical_success_effects", []), ctx, errors)
	_check_effects_field(roll.get("critical_failure_effects", []), ctx, errors)
	if roll.get("dice") == "1d20":
		if not (roll.get("difficulty") is int or roll.get("difficulty") is float):
			errors.append("%s Seuil de D20 invalide." % ctx)
		if not roll.get("bonuses",{}) is Dictionary:
			errors.append("%s Bonus de D20 invalides." % ctx)


static func _check_combat_field(combat, ctx: String, scenes: Dictionary, errors: Array[String]) -> void:
	if not combat is Dictionary:
		errors.append("%s: 'combat' malformé." % ctx)
		return

	var required_strings := ["enemy_name", "player_skill_var", "player_stamina_var", "player_luck_var", "victory_next", "defeat_next"]
	for field in required_strings:
		if not combat.has(field) or not (combat[field] is String) or combat[field] == "":
			errors.append("%s: 'combat.%s' manquant ou invalide." % [ctx, field])

	var required_ints := ["enemy_skill", "enemy_stamina"]
	if combat.has("d20"):
		_check_d20(combat.d20,ctx,scenes,errors)
	for key in ["player_name", "opening", "background", "artwork", "damage_effect", "player_portrait", "enemy_portrait"]:
		if combat.has(key) and not combat[key] is String:
			errors.append("%s 'combat.%s' doit être une chaîne." % [ctx, key])
	for field in required_ints:
		if not combat.has(field) or not (combat[field] is int or combat[field] is float):
			errors.append("%s: 'combat.%s' manquant ou invalide." % [ctx, field])

	if combat.has("victory_next") and combat["victory_next"] is String and not scenes.has(combat["victory_next"]):
		errors.append("%s: 'combat.victory_next' pointe vers '%s', introuvable." % [ctx, combat["victory_next"]])
	if combat.has("defeat_next") and combat["defeat_next"] is String and not scenes.has(combat["defeat_next"]):
		errors.append("%s: 'combat.defeat_next' pointe vers '%s', introuvable." % [ctx, combat["defeat_next"]])


static func _check_d20(rules, ctx: String, scenes: Dictionary, errors: Array[String]) -> void:
	if not rules is Dictionary or not rules.get("variants",{}) is Dictionary or not rules.get("dialogue",{}) is Dictionary:
		errors.append("%s Configuration D20 invalide." % ctx)
		return
	var defeat = rules.get("defeat_effects", [])
	if not defeat is Array:
		errors.append("%s Liste d’effets de défaite invalide." % ctx)
	else:
		for effect in defeat:
			if not effect is Dictionary:
				errors.append("%s Effet de défaite invalide." % ctx)
				continue
			_check_effects_field([effect], ctx, errors)
	for enemy in [rules.get("enemy")] + rules.get("variants",{}).values():
		if not enemy is Dictionary:
			errors.append("%s Adversaire D20 manquant." % ctx)
			continue
		for key in ["pv","agilite","force","weapon","armor"]:
			var value = enemy.get(key,0 if key == "armor" else null)
			if not (value is int or value is float) or value < (1 if key == "pv" else 0) or int(value) != value:
				errors.append("%s Valeur D20 invalide pour %s." % [ctx,key])
	var group = rules.get("group",1)
	if not (group is int or group is float) or group != int(group) or group < 1 or group > 3:
		errors.append("%s Le groupe doit compter de 1 à 3 ennemis." % ctx)
	for key in ["flee","flee_critical"]:
		if rules.has(key) and not scenes.has(rules[key]):
			errors.append("%s Destination D20 inconnue pour %s." % [ctx,key])
	for options in rules.get("dialogue",{}).values():
		if not options is Dictionary:
			errors.append("%s Dialogue D20 invalide." % ctx)
			continue
		for key in options:
			var item = options[key]
			if not item is Dictionary or not scenes.has(item.get("next","")):
				errors.append("%s Destination de dialogue inconnue pour %s." % [ctx,key])
				continue
			var value = item.get("price") if key == "Corrompre" else item.get("dc",14)
			if not (value is int or value is float) or value < 0:
				errors.append("%s Prix ou seuil invalide pour %s." % [ctx,key])


static func _check_condition_field(cond, ctx: String, errors: Array[String]) -> void:
	if cond == null:
		return
	if not cond is Dictionary:
		errors.append("%s: 'condition' malformée." % ctx)
		return

	if cond.has("and") or cond.has("or"):
		var list = cond.get("and", cond.get("or"))
		for sub in list:
			_check_condition_field(sub, ctx, errors)
	elif cond.has("not"):
		_check_condition_field(cond["not"], ctx, errors)
	elif cond.has("flag"):
		pass
	elif cond.has("var"):
		if not cond.has("op") or not _has_operand(cond):
			errors.append("%s: condition 'var' incomplète (op/value manquant)." % ctx)
		elif not VALID_CONDITION_OPS.has(cond["op"]):
			errors.append("%s: opérateur de condition inconnu '%s'." % [ctx, cond["op"]])
	else:
		errors.append("%s: nœud de condition non reconnu." % ctx)


static func _has_operand(node: Dictionary) -> bool:
	if not node.has("value_var"):
		return node.has("value")
	return not node.has("value") and node.value_var is String and not node.value_var.strip_edges().is_empty()


static func _check_effects_field(effects, ctx: String, errors: Array[String]) -> void:
	if effects == null:
		return
	for eff in effects:
		_check_condition_field(eff.get("condition"), ctx, errors)
		var op = eff.get("op", "")
		if not VALID_EFFECT_OPS.has(op):
			errors.append("%s: opérateur d'effet inconnu '%s'." % [ctx, op])
		elif str(eff.get("var", "")).strip_edges().is_empty() or not _has_operand(eff) or (op != "sub" and eff.has("value_var")):
			errors.append("%s: effet '%s' incomplet (var/value manquant)." % [ctx, op])
