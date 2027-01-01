extends "res://tests/chasseur_balance.gd"

# Variante confinée au banc d'essai. Le moteur tranche toujours réussite et riposte.
class Trial extends "res://scripts/combat/hunter_duel.gd":
	var margin := 0
	var partial := false

	func resolve(action: String, face: int) -> Dictionary:
		partial = false
		if action == "Esquive" and face>1 and face<20:
			var roll := test(action)
			var miss := roll.y-roll.x-face
			partial = miss>0 and miss<=margin
		return super.resolve(action,face)

	func damage(enemy: bool, power := false, factor := 1.0, counter := false) -> int:
		if not partial or not enemy: return super.damage(enemy,power,factor,counter)
		# Calculer avant plafonnement aux PV restants, même pour un coup fatal.
		var hp: int = hero.pv
		hero.pv = 10000
		var amount := mini(hp,ceili(super.damage(enemy,power,factor,counter)*.5))
		hero.pv = hp-amount
		return amount

func _initialize() -> void:
	var hero := Build.new().character("Aloïs")
	print("duel;force;agilite;pv;strategie;marge;victoires;assauts")
	for file in ["prologue","peage","malle","jour_quatre","manoir","sortie","jour_cinq","jour_six"]:
		var data = JSON.parse_string(FileAccess.get_file_as_string("res://story/scenes/%s.json" % file))
		for scene in data.scenes:
			if not scene.has("combat"): continue
			var chapter := 1 if file=="prologue" else int(scene.id.substr(1,1))
			var builds := [[5,5,35],[5,6,35],[6,6,38],[6,7,38]]
			var profiles := [builds[chapter-1]]
			if chapter==4: profiles.append_array([[5,8,35],[6,7,19],[8,5,44]])
			for profile in profiles:
				var h := hero.duplicate(true)
				h.merge({"force":profile[0],"agilite":profile[1],"pv":profile[2],"pv_max":20+3*profile[0]},true)
				var trial := Trial.new(h,scene.combat.d20)
				for policy in ["Mixte","Attentif","Toujours garde","Toujours esquive"]:
					for margin in [0,1,2,3]:
						if margin and policy=="Toujours garde": continue
						trial.margin = margin
						var wins := 0
						var turns := 0
						for run in RUNS:
							seed(7628+run)
							wins += int(fight(trial,policy))
							turns += trial.turn-1
						print("%s;%d;%d;%d;%s;%d;%.2f;%.2f" % [scene.id,h.force,h.agilite,profile[2],policy,margin,100.*wins/RUNS,float(turns)/RUNS])
	quit()
