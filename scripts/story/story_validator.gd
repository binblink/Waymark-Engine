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

		if scene.has("choices") and not (scene["choices"] as Array).is_empty() and scene.has("end"):
			warnings.append("%s a à la fois 'choices' et 'end'." % ctx)

		if scene.has("combat") and (scene.has("end") or (scene.has("choices") and not (scene["choices"] as Array).is_empty())):
			warnings.append("%s a à la fois 'combat' et 'choices'/'end'." % ctx)

		if scene.has("combat"):
			_check_combat_field(scene["combat"], ctx, scenes, errors)

		var has_choices: bool = scene.has("choices") and not (scene["choices"] as Array).is_empty()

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
	elif not DiceRollResolver.is_single_die(parsed):
		warnings.append("%s: seuls les dés uniques ('1dN') sont supportés pour l'instant — '%s' ne sera pas résolu correctement." % [ctx, dice])

	_check_effects_field(roll.get("success_effects", []), ctx, errors)
	_check_effects_field(roll.get("failure_effects", []), ctx, errors)


static func _check_combat_field(combat, ctx: String, scenes: Dictionary, errors: Array[String]) -> void:
	if not combat is Dictionary:
		errors.append("%s: 'combat' malformé." % ctx)
		return

	var required_strings := ["enemy_name", "player_skill_var", "player_stamina_var", "player_luck_var", "victory_next", "defeat_next"]
	for field in required_strings:
		if not combat.has(field) or not (combat[field] is String) or combat[field] == "":
			errors.append("%s: 'combat.%s' manquant ou invalide." % [ctx, field])

	var required_ints := ["enemy_skill", "enemy_stamina"]
	for field in required_ints:
		if not combat.has(field) or not (combat[field] is int or combat[field] is float):
			errors.append("%s: 'combat.%s' manquant ou invalide." % [ctx, field])

	if combat.has("victory_next") and combat["victory_next"] is String and not scenes.has(combat["victory_next"]):
		errors.append("%s: 'combat.victory_next' pointe vers '%s', introuvable." % [ctx, combat["victory_next"]])
	if combat.has("defeat_next") and combat["defeat_next"] is String and not scenes.has(combat["defeat_next"]):
		errors.append("%s: 'combat.defeat_next' pointe vers '%s', introuvable." % [ctx, combat["defeat_next"]])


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
		if not cond.has("op") or not cond.has("value"):
			errors.append("%s: condition 'var' incomplète (op/value manquant)." % ctx)
		elif not VALID_CONDITION_OPS.has(cond["op"]):
			errors.append("%s: opérateur de condition inconnu '%s'." % [ctx, cond["op"]])
	else:
		errors.append("%s: nœud de condition non reconnu." % ctx)


static func _check_effects_field(effects, ctx: String, errors: Array[String]) -> void:
	if effects == null:
		return
	for eff in effects:
		var op = eff.get("op", "")
		if not VALID_EFFECT_OPS.has(op):
			errors.append("%s: opérateur d'effet inconnu '%s'." % [ctx, op])
		elif not eff.has("var") or not eff.has("value"):
			errors.append("%s: effet '%s' incomplet (var/value manquant)." % [ctx, op])
