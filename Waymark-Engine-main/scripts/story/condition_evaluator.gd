class_name ConditionEvaluator
extends RefCounted

## Ported near-verbatim from Maeve's narrative_controller.gd
## (_eval_condition / _eval_cond_node) — this logic was already fully
## format-agnostic, operating purely on flags/vars dictionaries.

static func is_visible(obj: Dictionary, flags: Dictionary, vars: Dictionary) -> bool:
	var req_flag = obj.get("requires_flag", null)
	if req_flag != null:
		if req_flag is Array:
			for f in req_flag:
				if not flags.get(f, false):
					return false
		elif not flags.get(req_flag, false):
			return false

	var cond = obj.get("condition", null)
	if cond != null and not eval_condition_node(cond, flags, vars):
		return false

	return true


static func eval_condition_node(cond: Dictionary, flags: Dictionary, vars: Dictionary) -> bool:
	if cond.has("and"):
		for sub in cond["and"]:
			if not eval_condition_node(sub, flags, vars):
				return false
		return true

	if cond.has("or"):
		for sub in cond["or"]:
			if eval_condition_node(sub, flags, vars):
				return true
		return false

	if cond.has("not"):
		return not eval_condition_node(cond["not"], flags, vars)

	if cond.has("flag"):
		return flags.get(cond["flag"], false)

	if cond.has("var"):
		var val = vars.get(cond["var"], 0)
		if cond.has("value_var") and not vars.has(cond.value_var):
			return false
		var target = vars[cond.value_var] if cond.has("value_var") else cond["value"]
		# Unset variables default to zero, including before a text outcome exists.
		if (val is String) != (target is String):
			return cond["op"] == "neq"
		match cond["op"]:
			"eq": return val == target
			"neq": return val != target
			"gt": return val > target
			"gte": return val >= target
			"lt": return val < target
			"lte": return val <= target

	push_warning("ConditionEvaluator: nœud de condition invalide: %s" % [cond])
	return false
