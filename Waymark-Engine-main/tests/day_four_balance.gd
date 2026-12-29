extends SceneTree

const Duel = preload("res://scripts/combat/hunter_duel.gd")
const Build = preload("res://scripts/modules/hunter_build.gd")
const RUNS := 3000

func rules(file: String, id: String) -> Dictionary:
	var data = JSON.parse_string(FileAccess.get_file_as_string("res://story/scenes/%s.json" % file))
	for scene in data.scenes:
		if scene.id == id:
			assert(scene.combat.enemy_stamina == scene.combat.d20.enemy.pv)
			assert(scene.combat.enemy_skill == scene.combat.d20.enemy.agilite)
			return scene.combat.d20
	assert(false, id)
	return {}

func fighter(profile: int, physical := -1) -> Dictionary:
	var build := Build.new()
	build.index = profile
	var hero := build.character("Karn")
	if physical >= 0:
		hero[Build.KEYS[physical]] += 1
		hero.eloquence += 1
		hero.pv_max = 20 + 3 * hero.force
		hero.pv = hero.pv_max
	return hero

# Une tentative de persuasion au premier tour si demandée, puis attaque normale.
func fight(hero: Dictionary, config: Dictionary, persuade := false) -> bool:
	var duel := Duel.new(hero, config)
	duel.reset()
	var enemy_turn := duel.opening
	while hero.pv > 0 and duel.foe.pv > 0:
		var action := "Ennemi" if enemy_turn else "Attaque"
		if not enemy_turn and persuade and duel.available("Persuader"):
			action = "Persuader"
		duel.resolve(action, randi_range(1, 20))
		if duel.destination != "":
			return true
		if enemy_turn:
			duel.prepare()
		enemy_turn = not enemy_turn
	return hero.pv > 0

func measure(wolves: Dictionary, guard: Dictionary, patrol: Dictionary, physical: int) -> void:
	for profile in range(Build.CUSTOM):
		var hero := fighter(profile, physical)
		var first := 0
		var both := 0
		var alone := 0
		var remaining := 0
		var potion := 0
		var triple := 0
		var spoken := 0
		for i in RUNS:
			seed(400000 + i)
			hero.pv = hero.pv_max
			if fight(hero, guard):
				first += 1
				remaining += int(hero.pv)
				var after_guard := int(hero.pv)
				seed(500000 + i)
				if fight(hero, patrol):
					both += 1
				# Même tirage avec une potion disponible dans la fiche entre les duels.
				hero.pv = mini(hero.pv_max, after_guard + 15)
				seed(500000 + i)
				if fight(hero, patrol):
					potion += 1
			seed(500000 + i)
			hero.pv = hero.pv_max
			if fight(hero, patrol):
				alone += 1
			hero.pv = hero.pv_max
			seed(400000 + i)
			if fight(hero, guard, true):
				seed(500000 + i)
				if fight(hero, patrol, true):
					spoken += 1
			hero.pv = hero.pv_max
			seed(300000 + i)
			if fight(hero, wolves):
				seed(400000 + i)
				if fight(hero, guard):
					seed(500000 + i)
					if fight(hero, patrol):
						triple += 1
		print("%s F%d A%d | garde %.1f%% | PV %.1f | patrouille seule %.1f%% | deux victoires %.1f%% | avec potion %.1f%% | trois sans soins %.1f%% | parole %.1f%%" % [
			hero.profil, hero.force, hero.agilite, first * 100.0 / RUNS, float(remaining) / maxi(1, first),
			alone * 100.0 / RUNS,
			both * 100.0 / RUNS, potion * 100.0 / RUNS, triple * 100.0 / RUNS, spoken * 100.0 / RUNS])

func measure_day_five() -> void:
	for road in ["i3_garde_route","i3_garde_foret","i3_chasseuse"]:
		var config := rules("jour_cinq",road)
		for profile in Build.CUSTOM:
			var rates := PackedStringArray()
			for strength in [2,1,0]:
				var hero := fighter(profile)
				hero.force += strength
				hero.agilite += 2-strength
				hero.eloquence = mini(10,hero.eloquence+2)
				hero.pv_max = 20 + 3 * hero.force
				var wins := 0
				for i in RUNS:
					seed(600000 + i)
					hero.pv = hero.pv_max
					if fight(hero,config):
						wins += 1
				rates.append("%.1f%%" % (100.0 * wins / RUNS))
			print(road, " ", Build.PROFILES[profile], " FF / FA / AA ", " / ".join(rates))

func measure_day_six() -> void:
	var config := rules("jour_six","i4_duel")
	for profile in Build.CUSTOM:
		for strength in [3,2,1,0]:
			var hero := fighter(profile)
			hero.force += strength
			hero.agilite += 3-strength
			if hero.force > 10 or hero.agilite > 10:
				continue
			hero.pv_max = 20 + 3 * hero.force
			var rates := PackedStringArray()
			for hp in [hero.pv_max, 5 + roundi(hero.pv_max * 0.5)]:
				var wins := 0
				for i in RUNS:
					seed(700000 + i)
					hero.pv = hp
					if fight(hero,config):
						wins += 1
				rates.append("%.1f%%" % (100.0 * wins / RUNS))
			print(hero.profil, " F",hero.force," A",hero.agilite," | pleine santé / après 5 PV et repos ", " / ".join(rates))

func _initialize() -> void:
	if "--jour6" in OS.get_cmdline_user_args():
		measure_day_six()
		quit()
		return
	measure_day_five()
	if "--marrek" in OS.get_cmdline_user_args() or "--jour5" in OS.get_cmdline_user_args():
		quit()
		return
	var wolves := rules("jour_quatre", "i2_meute")
	var guard := rules("manoir", "i2_garde_veyr")
	var patrol := rules("sortie", "i2_patrouille")
	var toll := rules("peage", "i1_bandits")
	var thieves := rules("malle", "i2_pillards")
	for profile in Build.CUSTOM:
		var rates := PackedStringArray()
		for duel_case in [[toll,-1],[thieves,0],[thieves,1],[wolves,0],[wolves,1]]:
			var config: Dictionary = duel_case[0]
			var hero := fighter(profile,duel_case[1])
			var wins := 0
			for i in RUNS:
				seed(300000 + i)
				hero.pv = hero.pv_max
				if fight(hero, config):
					wins += 1
			rates.append("%.1f%%" % (100.0 * wins / RUNS))
		print(Build.PROFILES[profile], " péage / pillards F puis A / loups F puis A : ", " / ".join(rates))
	for physical in [0,1]:
		measure(wolves, guard, patrol, physical)
	quit()
