extends SceneTree

const Build := preload("res://scripts/modules/hunter_build.gd")
const Duel := preload("res://scripts/combat/hunter_duel.gd")
const RUNS := 10000

func _initialize() -> void:
	var path := OS.get_cmdline_user_args()
	var hero := Build.new().character("Aloïs")
	assert(hero.pv == 35 and hero.force == 5 and hero.agilite == 5 and hero.potions == 0)
	print("Rencontre | attaque | 60 % garde | 60 % esquive | 60 % moitié-moitié")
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
			for policy in ["Attaque","Défense","Esquive","Mixte"]:
				seed(7628)
				var wins := 0
				for run in RUNS:
					duel.reset()
					if duel.opening:
						duel.resolve("Ennemi",randi_range(1,20))
						duel.prepare()
					while duel.hero.pv > 0 and duel.foe.pv > 0:
						var action := "Attaque"
						if duel.heavy and randf()<.6:
							action = policy
							if action=="Mixte":
								action = "Esquive" if randf()<.5 else "Défense"
						var result := duel.resolve(action,randi_range(1,20) if duel.needs_die(action) else 0)
						if result.replies:
							duel.resolve("Ennemi",randi_range(1,20))
						duel.prepare()
					wins += int(duel.foe.pv<=0)
				line += " | %.1f" % (100.*wins/RUNS)
			print(line)
	quit()
