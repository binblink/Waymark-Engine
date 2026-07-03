class_name EffectRunner
extends RefCounted

## set/add/sub branch ported from Maeve's _run_effects; rename/set_status
## dropped (contact-specific, no equivalent in a single-narrator book).
## apply_templates ported from Maeve's one-liner using Godot's built-in
## String.format().

static func apply_effects(effects: Array, vars: Dictionary) -> void:
	for effect in effects:
		var op = effect.get("op", "")
		match op:
			"set":
				vars[effect["var"]] = effect["value"]
			"add":
				vars[effect["var"]] = vars.get(effect["var"], 0) + effect["value"]
			"sub":
				vars[effect["var"]] = vars.get(effect["var"], 0) - effect["value"]
			_:
				push_warning("EffectRunner: op d'effet inconnu: '%s'" % op)


static func apply_templates(text: String, vars: Dictionary) -> String:
	return text.format(vars)
