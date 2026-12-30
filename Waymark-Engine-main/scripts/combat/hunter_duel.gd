extends RefCounted

const WEAPONS := {"Épée longue":5, "Épée":4, "Rapière":4, "Épée courte":3}
const ARMOUR := {"Cotte de mailles":2, "Armure légère":1}
const TALK := ["Intimider","Persuader","Corrompre","Reddition"]
var hero: Dictionary
var foe: Dictionary
var config: Dictionary
var initial: Dictionary
var used := []
var turn := 1
var guard := false
var heavy := false
var opening := false
var dodge_bonus := 0
var destination := ""

func _init(vars: Dictionary, rules: Dictionary) -> void:
	hero = vars
	initial = vars.duplicate(true)
	config = rules

func reset() -> void:
	hero.clear()
	hero.merge(initial.duplicate(true))
	dodge_bonus = 2 if config.get("strike") == "bell" and hero.get("approche_sonneur") == "bras" else 0
	foe = config.enemy.duplicate(true)
	foe.pv_max = foe.pv
	used.clear()
	turn = 1
	guard = false
	destination = ""
	opening = foe.agilite > hero.agilite
	match config.get("initiative","normal"):
		"surprise": opening = false
		"ambush": opening = hero.perception < config.get("detection",5)
	prepare(true)

func prepare(first := false) -> void:
	heavy = not (first and opening) and ((first and config.get("first_heavy",false)) or randf() < 0.35)

func count_alive() -> int:
	return ceili(float(foe.pv) * config.get("group",1) / foe.pv_max)

func lethal() -> bool:
	return initial.pv * 4 <= initial.pv_max

func hint() -> String:
	var warning := "Attaque puissante en vue." if heavy else "Attaque normale en vue."
	return warning

func talks() -> Dictionary:
	return config.get("dialogue",{}).get(hero.get("ennemi",""),config.get("dialogue",{}).get("*",{}))

func available(action: String) -> bool:
	match action:
		"Potion": return hero.potions > 0 and hero.pv < hero.pv_max
		"Fuite": return not config.get("flee","").is_empty()
		"Dialogue":
			for key in talks():
				if key in TALK and available(key): return true
			return false
	if action in TALK:
		if action in used or not talks().has(action): return false
		if action == "Corrompre": return hero.couronnes >= talks()[action].price
		if action == "Reddition": return foe.pv * 3 <= foe.pv_max
	return true

func needs_die(action: String) -> bool:
	if action in TALK:
		return action != "Corrompre" and not hero.get(talks()[action].get("proof",""),false)
	return action not in ["Défense","Potion"]

func evasion_bonus() -> int:
	return dodge_bonus + (4 if heavy else 0)

func test(action: String) -> Vector2i:
	if action in TALK:
		var stat := "force" if action == "Intimider" else "eloquence"
		return Vector2i(hero[stat],talks()[action].get("dc",14) - (2 if foe.pv * 10 < foe.pv_max * 3 else 0))
	if action in ["Fuite","Esquive"]:
		return Vector2i(hero.agilite + (evasion_bonus() if action == "Esquive" else 0),10+foe.agilite)
	if action == "Ennemi":
		return Vector2i(foe.agilite,8+hero.agilite)
	return Vector2i(hero.agilite - (4 if action == "Puissante" else 0),8+foe.agilite)

static func weapon_damage(strength: int, weapon: String) -> int:
	return strength + WEAPONS.get(weapon,2)

func damage(enemy: bool, power := false, factor := 1.0, counter := false) -> int:
	var base: int = foe.force + foe.weapon if enemy else weapon_damage(hero.force,hero.arme)
	var armor: int = ARMOUR.get(hero.get("armure",""),0) + int(hero.talent == "Endurci") if enemy else foe.get("armor",0)
	var raw := ceilf(base * 0.5) if counter else base * ((2.0 if enemy else 1.5) if power else 1.0) * factor
	var amount := maxi(1,ceili((raw - armor) * (0.30 if enemy and guard else 1.0)))
	var target := hero if enemy else foe
	amount = mini(amount,target.pv)
	target.pv -= amount
	return amount

# Each result lists the enemy actions still owed before the next decision.
func resolve(action: String, face: int) -> Dictionary:
	var check := test(action)
	if action == "Esquive": dodge_bonus = 0
	var ok := not needs_die(action) or face == 20 or (face != 1 and face + check.x >= check.y)
	var result := {"message":"","replies":1}
	match action:
		"Défense":
			guard = true
			result.message = "En garde  ·  dégâts réduits de 70 %"
		"Potion":
			var heal := mini(15,hero.pv_max-hero.pv)
			hero.potions -= 1
			hero.pv += heal
			result.message = "Potion  ·  +%d PV" % heal
		"Fuite":
			if ok:
				destination = config.get("flee_critical",config.flee) if face == 20 else config.flee
				if face == 20: EffectRunner.apply_effects(config.get("flee_bonus",[]),hero)
				result.message = "Vous semez votre adversaire."
			else:
				result.replies = 2 if face == 1 else 1
				result.message = "Fuite manquée !"
		"Esquive":
			result.replies = 0
			if not ok:
				result.message = "Esquive manquée  ·  −%d PV" % damage(true,heavy,1.5 if face == 1 else 1.0)
			elif heavy:
				result.message = "Esquive et riposte  ·  ennemi −%d PV" % damage(false)
			elif face == 20 or hero.talent == "Riposte":
				result.message = "Esquive et riposte  ·  ennemi −%d PV" % damage(false,false,1.0,true)
			else:
				result.message = "Vous évitez le coup."
		"Attaque","Puissante","Ennemi":
			var enemy := action == "Ennemi"
			if enemy: result.replies = 0
			if face == 1:
				result.message = "Riposte  ·  %s −%d PV" % ["ennemi" if enemy else "vous",damage(not enemy,false,1.0,true)]
			elif ok:
				var loss := damage(enemy,heavy if enemy else action == "Puissante",2.0 if face == 20 else 1.0)
				result.message = "%s  ·  −%d PV" % ["Vous êtes touché" if enemy else "Ennemi touché",loss]
			else:
				result.message = "L’adversaire rate son coup." if enemy else "Votre coup manque sa cible."
			if enemy:
				if guard and heavy and face != 1 and hero.pv > 0:
					result.message += "  ·  Riposte −%d PV" % damage(false,false,1.0,true)
				guard = false
		_:
			used.append(action)
			if action == "Corrompre": hero.couronnes -= talks()[action].price
			if ok: destination = talks()[action].next
			result.message = talks()[action].get("success","Accord conclu.") if ok else "Votre adversaire refuse."
	if hero.pv <= 0 or foe.pv <= 0 or destination != "":
		result.replies = 0
	return result
