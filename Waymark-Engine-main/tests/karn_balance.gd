extends SceneTree

# Independent benchmark. Uses the same character builder and D20 resolver as the arena.
const Build = preload("res://scripts/modules/hunter_build.gd")
const Duel = preload("res://scripts/combat/hunter_duel.gd")
const Check = preload("res://scenes/book/hunter_check.gd")
# Alternative paths in quest order, not a series of mandatory rolls.
const CHECKS := [["perception",12],["force",12],["eloquence",12],["intelligence",12],
	["intelligence",12],["agilite",12],["force",12],["agilite",12],["force",12],
	["perception",12],["agilite",12],["eloquence",9],["perception",15],["perception",18],["intelligence",15],["eloquence",15]]
const RUNS := 1000
const POLICIES := ["Attaque", "Puissante", "Garde", "Esquive", "Potion"]

func _initialize() -> void:
	print("profil;armure;stratégie;victoires;actions_moyennes;potions_bues")
	for profile in Build.PROFILES.size():
		var build := Build.new()
		build.index = profile
		if profile == Build.CUSTOM:
			build.allocations[profile] = [8,8,2,2,2]
			build.custom_talent = 1
			build.custom_kit = 0
		assert(build.remaining() == 0)
		var hero := build.character("Test")
		var successes := 0
		for check in CHECKS:
			for face in range(1,21):
				successes += int(Check.succeeds(face,hero[check[0]],check[1]))
		print("# %s : %d / %d" % [hero.profil,successes,CHECKS.size()*20])
		if "--checks" in OS.get_cmdline_user_args(): continue
		for armor in [1,4]:
			var rules := {"group":3,"enemy":{"pv":30,"force":3,"weapon":3,"agilite":4,"armor":armor}}
			for policy in POLICIES:
				var initial := hero.duplicate(true)
				initial.potions = int(policy == "Potion")
				var duel := Duel.new(initial,rules)
				var wins := 0
				var turns := 0
				var potions := 0
				for trial in RUNS:
					seed(20261222 + trial)
					duel.reset()
					if duel.opening:
						duel.resolve("Ennemi",randi_range(1,20))
						duel.prepare()
					var actions := 0
					while duel.hero.pv > 0 and duel.foe.pv > 0:
						var action := "Attaque"
						if policy == "Puissante":
							action = policy
						elif policy == "Potion" and duel.hero.potions > 0 and duel.hero.pv_max-duel.hero.pv >= 15:
							action = policy
							potions += 1
						elif actions % 2 == 0 and policy in ["Garde","Esquive"]:
							action = "Défense" if policy == "Garde" else "Esquive"
						var result := duel.resolve(action,randi_range(1,20) if duel.needs_die(action) else 0)
						if result.replies:
							duel.resolve("Ennemi",randi_range(1,20))
						actions += 1
						if actions > 500:
							push_error("Combat interminable")
							quit(1)
							return
						duel.prepare()
					wins += int(duel.foe.pv <= 0)
					turns += actions
				print("%s;%d;%s;%d;%.2f;%d" % [hero.profil,armor,policy,wins,float(turns)/RUNS,potions])
	quit()
