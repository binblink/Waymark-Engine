class_name CombatResolver
extends RefCounted

## Pure Fighting Fantasy round math — no RNG, no UI, no JSON knowledge. Every
## function takes dice sums that were already rolled elsewhere (same
## convention as DiceRollResolver.resolve_check), so this file is the only
## place a future alternate combat system (Lone Wolf, custom) would need to
## replace.

const BASE_DAMAGE := 2


static func resolve_round(player_roll: int, player_skill: int, enemy_roll: int, enemy_skill: int) -> Dictionary:
	var player_score := player_roll + player_skill
	var enemy_score := enemy_roll + enemy_skill

	if player_score > enemy_score:
		return {"winner": "player", "base_damage": BASE_DAMAGE}
	if enemy_score > player_score:
		return {"winner": "enemy", "base_damage": BASE_DAMAGE}
	return {"winner": "draw", "base_damage": 0}


## Classic "Test your Luck": roll 2d6, Lucky if the sum is <= current Luck.
static func test_luck(luck_roll: int, current_luck: int) -> bool:
	return luck_roll <= current_luck


static func luck_percent(current_luck: int) -> int:
	var successes := 0
	for first in range(1,7):
		for second in range(1,7):
			if test_luck(first+second,current_luck):
				successes += 1
	return roundi(100.0 * successes / 36.0)


## Classic FF luck-adjusted damage: winning + Lucky doubles it, winning +
## Unlucky halves it (rounded down to 1); losing + Lucky softens it to 1,
## losing + Unlucky worsens it to 3.
static func apply_luck_to_damage(base_damage: int, tester_won_round: bool, lucky: bool) -> int:
	if tester_won_round:
		return base_damage * 2 if lucky else 1
	return 1 if lucky else base_damage + 1
