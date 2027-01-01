extends SceneTree

# Experimental benchmark only. Run headless with --script res://tests/signals_balance.gd
const Build := preload("res://scripts/modules/hunter_build.gd")
const Duel := preload("res://scripts/combat/hunter_duel.gd")
const RUNS := 10000
const ANSWERS := ["Défense","Esquive","Attaque"]
const POLICIES := ["Esquive","Hasard","Lecture","Défense","Attaque"]

func _initialize() -> void:
	print("scene;regles;strategie;duels;victoires;pourcentage;assauts")
	for file in ["prologue","peage","malle","jour_quatre","manoir","sortie","jour_cinq","jour_six"]:
		var data = JSON.parse_string(FileAccess.get_file_as_string("res://story/scenes/%s.json"%file))
		for scene in data.scenes:
			if not scene.has("combat"): continue
			var player := Build.new().character("Aloïs")
			if file not in ["prologue","peage"]:
				player.agilite += 1
				player.perception += 1
			if scene.id.begins_with("i3_") or scene.id=="i4_duel":
				player.force += 1
				player.eloquence += 1
			if scene.id=="i3_garde_foret":
				player.perception -= 1
				player.intelligence += 1
			if scene.id=="i4_duel":
				player.agilite += 1
				player.intelligence += 1
			player.pv_max = 20 + player.force*3
			player.pv = player.pv_max
			var duel := Duel.new(player,scene.combat.d20)
			for variant in [false,true]:
				if variant and (duel.config.get("bell_cycle",false) or duel.config.get("marrek",false) or file=="prologue"):
					continue
				for policy in POLICIES:
					var turns := 0
					var wins := 0
					for i in RUNS:
						# Common random numbers even when a guard needs no die.
						seed(7628+i)
						wins += int(play(duel,variant,policy))
						turns += duel.turn-1
					print("%s;%s;%s;%d;%d;%.2f;%.2f"%[scene.id,"essai" if variant else "actuel",policy,RUNS,wins,100.*wins/RUNS,float(turns)/RUNS])
	quit()

func play(duel: Duel, variant: bool, policy: String) -> bool:
	duel.reset()
	if duel.opening:
		duel.resolve("Ennemi",randi_range(1,20))
		duel.opening = false
		duel.prepare()
	while duel.hero.pv>0 and duel.foe.pv>0:
		var sign_index := randi_range(0,2)
		var random_index := randi_range(0,2)
		var face := randi_range(1,20)
		var reply := randi_range(1,20)
		var action := "Attaque"
		if duel.heavy:
			match policy:
				"Hasard": action = ANSWERS[random_index]
				"Lecture":
					if variant: action = ANSWERS[sign_index]
					else: action = "Défense" if random_index==0 or duel.predictable("Esquive") else "Esquive"
				_: action = policy
		elif duel.opportunity or duel.predictable("Attaque") or duel.hand_raised():
			action = "Puissante"
		# Three equally frequent signs on heavy turns only. Test a sweep
		# (parry), a vertical blow (dodge), or a rush (strike first).
		var special := variant and duel.heavy
		if special and action=="Esquive" and sign_index!=1:
			duel.dodge_bonus = -4
		var result := duel.resolve(action,face if duel.needs_die(action) else 0)
		if special and sign_index==2 and action=="Attaque" and result.replies:
			var hit := duel.test("Attaque")
			if face==20 or (face!=1 and face+hit.x>=hit.y):
				result.replies = 0
		if result.replies:
			duel.resolve("Ennemi",reply)
			if special and sign_index==0 and action=="Défense" and duel.hero.pv>0 and duel.foe.pv>0:
				# Upgrade the automatic half counter to full damage.
				var base := Duel.weapon_damage(duel.hero.force,duel.hero.arme)
				duel.foe.pv = maxi(0,duel.foe.pv-floori(base*.5))
		duel.turn += 1
		duel.prepare()
	return duel.foe.pv<=0
