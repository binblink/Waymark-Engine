class_name DiceRollResolver
extends RefCounted

## Parses simple dice notation ("1d20", "1d6", ...) and resolves a roll
## check. Only single-die notation is supported for now — DiceRoller's
## visual roll can't be told to land on an externally pre-computed
## multi-die sum without a mismatch between the animated result and the
## resolved one, so multi-die notation is flagged by the validator rather
## than silently mishandled.

static func parse_dice_notation(notation: String) -> Dictionary:
	var parts := notation.split("d")
	if parts.size() != 2:
		return {}
	if not parts[0].is_valid_int() or not parts[1].is_valid_int():
		return {}
	return {"count": parts[0].to_int(), "sides": parts[1].to_int()}


static func is_single_die(parsed: Dictionary) -> bool:
	return parsed.has("count") and parsed["count"] == 1


static func resolve_check(dice_result: int, stat_value: int, difficulty: int) -> bool:
	return dice_result + stat_value >= difficulty
