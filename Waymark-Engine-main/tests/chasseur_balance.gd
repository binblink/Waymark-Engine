extends SceneTree

const Build := preload("res://scripts/modules/hunter_build.gd")
const Duel := preload("res://scripts/combat/hunter_duel.gd")
const RUNS := 10000

func _initialize() -> void:
	var path := OS.get_cmdline_user_args()
	var hero := Build.new().character("Aloïs")
	if path.has("revanche"):
		rematches(hero)
		quit()
		return
	assert(hero.pv == 35 and hero.force == 5 and hero.agilite == 5 and hero.potions == 0)
	if path.has("chaines"):
		series(hero)
		quit()
		return
	print("Rencontre | attaque | 60 % garde | 60 % esquive | 60 % moitié-moitié | attentif | simple (assauts, % ≤3) | attentif (assauts, % ≤3)")
	for file in ["prologue","peage","malle","jour_quatre","manoir","sortie","jour_cinq","jour_six"]:
		var data = JSON.parse_string(FileAccess.get_file_as_string("res://story/scenes/%s.json" % file))
		for scene in data.scenes:
			if not scene.has("combat"): continue
			var combat: Dictionary = scene.combat
			assert(combat.enemy_stamina == combat.d20.enemy.pv and combat.enemy_skill == combat.d20.enemy.agilite)
			var line: String = scene.id
			var player := hero.duplicate(true)
			var steps := 0 if file == "prologue" else int(scene.id.substr(1,1))-1
			for i in mini(steps,path.size()):
				for key in path[i].split(","):
					player[key] += 1
			player.pv_max = 20 + 3*player.force
			player.pv = player.pv_max
			var duel := Duel.new(player,combat.d20)
			var duration := ""
			for policy in ["Attaque","Défense","Esquive","Mixte","Attentif"]:
				seed(7628)
				var wins := 0
				var rounds := 0
				var short_count := 0
				for run in RUNS:
					wins += int(fight(duel, policy))
					rounds += duel.turn-1
					short_count += int(duel.turn-1 <= 3)
				line += " | %.1f" % (100.*wins/RUNS)
				if policy in ["Mixte","Attentif"]:
					duration += " | %.2f, %.1f" % [float(rounds)/RUNS,100.*short_count/RUNS]
			print(line+duration)
	quit()

func fight(duel: Duel, policy: String) -> bool:
	duel.reset()
	if duel.opening:
		duel.resolve("Ennemi",randi_range(1,20))
		duel.opening = false
		duel.prepare()
	while duel.hero.pv > 0 and duel.foe.pv > 0:
		var action := "Attaque"
		if duel.heavy and policy in ["Toujours garde","Toujours esquive"]:
			action = "Défense" if policy=="Toujours garde" else "Esquive"
		elif policy in ["Attentif","Patient"]:
			if duel.heavy:
				action = "Esquive" if randf()<.5 and not duel.predictable("Esquive") else "Défense"
			elif duel.opportunity or (duel.hand_raised() and policy=="Attentif") or duel.predictable("Attaque"):
				action = "Puissante"
		elif duel.heavy and randf()<.6:
			action = policy
			if action=="Mixte":
				action = "Esquive" if randf()<.5 else "Défense"
		var result := duel.resolve(action,randi_range(1,20) if duel.needs_die(action) else 0)
		if result.replies:
			duel.resolve("Ennemi",randi_range(1,20))
		duel.turn += 1
		duel.prepare()
	return duel.foe.pv<=0

# Test both proposed caps independently of the live limit. The portrait,
# health and inventory are restored for every sample by Duel.reset().
func rematches(hero: Dictionary) -> void:
	var data = JSON.parse_string(FileAccess.get_file_as_string("res://story/scenes/jour_six.json"))
	var rules: Dictionary
	for scene in data.scenes:
		if scene.id=="i4_duel": rules = scene.combat.d20
	assert(rules.bell_cycle)
	hero.merge({"force":6,"agilite":7,"intelligence":4,"eloquence":5,"perception":6,"pv_max":38},true)
	print("Arme | observation | PV | bonus | simple | attentif | patient (victoires, assauts moyens)")
	for sword in ["Épée","Épée longue"]:
		for seen in [false,true]:
			for hp in [38,29,19,10]:
				hero.arme = sword
				hero.approche_sonneur = "bras" if seen else ""
				hero.pv = hp
				var duel := Duel.new(hero,rules)
				for bonus in 4:
					duel.rematch_bonus = bonus
					var line := "%s | %s | %d | %d" % [sword,seen,hp,bonus]
					for policy in ["Mixte","Attentif","Patient"]:
						seed(7628)
						var wins := 0
						var rounds := 0
						for run in 4000:
							wins += int(fight(duel,policy))
							rounds += duel.turn-1
						line += " | %.1f, %.2f" % [wins/40.0,rounds/4000.0]
					print(line)

# Tous les combats doivent être gagnés. Une défaite clôt la mesure, pas forcément le récit.
func series(hero: Dictionary) -> void:
	var rules := {}
	for file in ["jour_quatre","manoir","sortie","jour_cinq"]:
		var data = JSON.parse_string(FileAccess.get_file_as_string("res://story/scenes/%s.json" % file))
		for scene in data.scenes:
			if scene.has("combat"):
				rules[scene.id] = scene.combat.d20
	hero.agilite += 1
	hero.perception += 1
	print("Parcours | potion avant le dernier | PV moyens à chaque entrée et après victoire | toutes victoires (%)")
	measure(hero,rules,["i2_garde_veyr","i2_patrouille"])
	measure(hero,rules,["i2_meute","i2_garde_veyr","i2_patrouille"])
	measure(hero,rules,["i2_meute","i2_garde_veyr","i2_patrouille"],true)
	hero.force += 1
	hero.eloquence += 1
	hero.pv_max = 20 + 3*hero.force
	measure(hero,rules,["i3_garde_route","i3_chasseuse"])
	measure(hero,rules,["i3_garde_foret","i3_chasseuse"])
	hero.perception -= 1
	hero.intelligence += 1
	measure(hero,rules,["i3_garde_foret","i3_chasseuse"])

func measure(hero: Dictionary, rules: Dictionary, path: Array, heal := false) -> void:
	for potion in [false,true]:
		var count := PackedInt32Array()
		var health := PackedInt32Array()
		count.resize(path.size()+1)
		health.resize(path.size()+1)
		var player := hero.duplicate(true)
		for run in RUNS:
			player.pv = hero.pv_max
			player.potions = int(potion)
			for i in path.size():
				if heal and i==1: player.pv = player.pv_max
				if potion and i==path.size()-1 and player.pv<player.pv_max:
					player.pv = mini(player.pv_max,player.pv+15)
					player.potions -= 1
				count[i] += 1
				health[i] += player.pv
				# Même tirage avec et sans potion pour chaque rencontre.
				seed(7628+run*5+i)
				if not fight(Duel.new(player,rules[path[i]]),"Mixte"): break
				if i==path.size()-1:
					count[i+1] += 1
					health[i+1] += player.pv
		var means := PackedStringArray()
		for i in count.size():
			means.append("%.1f" % (float(health[i])/count[i]) if count[i] else "—")
		print("%s P%d%s | %s | %s | %.1f" % [" + ".join(path),hero.perception," Ysilde" if heal else "",potion," / ".join(means),100.0*count[-1]/RUNS])
