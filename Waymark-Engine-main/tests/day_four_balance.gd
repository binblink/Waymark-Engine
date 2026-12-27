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

func fighter(profile: int, specialist: bool) -> Dictionary:
	var build := Build.new()
	build.index = profile
	for stat in ([2, 2, 3, 3, 4] if specialist else [0, 1, 2, 3, 4]):
		build.change(stat, 1)
	var hero := build.character("Karn")
	hero.perception += 2 # Fin du chapitre I
	return hero

# Une attaque normale par tour, initiative et ripostes comprises.
func fight(hero: Dictionary, config: Dictionary) -> bool:
	var duel := Duel.new(hero, config)
	duel.reset()
	var enemy_turn := duel.opening
	while hero.pv > 0 and duel.foe.pv > 0:
		duel.resolve("Ennemi" if enemy_turn else "Attaque", randi_range(1, 20))
		if enemy_turn:
			duel.prepare()
		enemy_turn = not enemy_turn
	return hero.pv > 0

func measure(wolves: Dictionary, guard: Dictionary, patrol: Dictionary, specialist: bool) -> void:
	for profile in range(Build.CUSTOM):
		var hero := fighter(profile, specialist)
		var first := 0
		var both := 0
		var alone := 0
		var remaining := 0
		var potion := 0
		var triple := 0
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
			seed(300000 + i)
			if fight(hero, wolves):
				seed(400000 + i)
				if fight(hero, guard):
					seed(500000 + i)
					if fight(hero, patrol):
						triple += 1
		print("%s F%d A%d | garde %.1f%% | PV %.1f | patrouille seule %.1f%% | deux victoires %.1f%% | avec potion %.1f%% | trois sans soins %.1f%%" % [
			hero.profil, hero.force, hero.agilite, first * 100.0 / RUNS, float(remaining) / maxi(1, first),
			alone * 100.0 / RUNS,
			both * 100.0 / RUNS, potion * 100.0 / RUNS, triple * 100.0 / RUNS])

func _initialize() -> void:
	var wolves := rules("jour_quatre", "i2_meute")
	var guard := rules("manoir", "i2_garde_veyr")
	var patrol := rules("sortie", "i2_patrouille")
	for specialist in [false, true]:
		measure(wolves, guard, patrol, specialist)
	quit()
