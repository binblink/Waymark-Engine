class_name EffectRunner
extends RefCounted

## set/add/sub branch ported from Maeve's _run_effects; rename/set_status
## dropped (contact-specific, no equivalent in a single-narrator book).
## apply_templates ported from Maeve's one-liner using Godot's built-in
## String.format().

static func apply_effects(effects: Array, vars: Dictionary, flags: Dictionary = {}) -> void:
	for effect in effects:
		if not ConditionEvaluator.is_visible(effect, flags, vars):
			continue
		var op = effect.get("op", "")
		match op:
			"set":
				vars[effect["var"]] = effect["value"]
			"add":
				var key = effect["var"]
				var amount = effect["value"]
				var current = vars.get(key, 0)
				if effect.has("max_var"):
					var limit = vars[effect["max_var"]]
					if effect.get("fraction_of_max", false):
						amount = roundi(limit * amount)
					vars[key] = min(current + amount, limit)
				else:
					vars[key] = current + amount
			"sub":
				var cost = vars[effect.value_var] if effect.has("value_var") else effect["value"]
				var remaining = vars.get(effect["var"], 0) - cost
				vars[effect["var"]] = max(remaining,effect.min) if effect.has("min") else remaining
			_:
				push_warning("EffectRunner: op d'effet inconnu: '%s'" % op)


static func purse(amount: int) -> String:
	return "%d couronne%s" % [amount,"" if amount==1 else "s"]


static func apply_templates(text: String, vars: Dictionary) -> String:
	if not text.contains("{"):
		return text
	# JSON numbers are floats. Hide redundant decimals only in the rendered copy.
	var display := vars.duplicate()
	for key in display:
		var value = display[key]
		if value is float and is_finite(value) and value == floor(value) and absf(value) < 9.223372036854776e18:
			display[key] = int(value)
	if text.contains("{bourse}"):
		display.bourse = purse(vars.get("couronnes",0))
	return text.format(display)
