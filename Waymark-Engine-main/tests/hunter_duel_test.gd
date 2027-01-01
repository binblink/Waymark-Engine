extends SceneTree

const Duel = preload("res://scripts/combat/hunter_duel.gd")

func _initialize() -> void:
	var hero := {"pv":40,"pv_max":40,"agilite":4,"force":5,"perception":5,"arme":"Épée",
		"armure":"Armure légère","talent":"Riposte","potions":2,"eloquence":3,"couronnes":50}
	var config := {"enemy":{"pv":30,"force":4,"agilite":4,"weapon":5,"armor":1},
		"group":3,"flee":"road","dialogue":{"*":{"Persuader":{"dc":14,"next":"peace"},
		"Corrompre":{"price":20,"next":"peace"},"Reddition":{"next":"peace"}}}}
	var bell := config.duplicate(true)
	var sequence := Duel.new(hero.duplicate(true),config)
	sequence.reset()
	for i in 1000:
		var previous := sequence.heavy
		sequence.prepare()
		assert(not (previous and sequence.heavy))
	assert(EffectRunner.purse(1)=="1 couronne" and EffectRunner.purse(2)=="2 couronnes")
	check_special_rules(hero,config)
	check_opportunity(hero,config)
	bell.strike = "bell"
	hero.approche_sonneur = "bras"
	var observed := Duel.new(hero.duplicate(true),bell)
	for heavy in [true,false]:
		for face in [1,20]:
			observed.reset()
			observed.heavy = heavy
			var base := 4 + (4 if heavy else 0)
			assert(observed.test("Fuite").x == 4 and observed.test("Esquive").x == base+2)
			observed.resolve("Attaque",10)
			assert(observed.test("Esquive").x == base+2)
			observed.resolve("Esquive",face)
			assert(observed.test("Esquive").x == base)
	var d := Duel.new(hero,config)
	d.reset()
	assert(not d.opening and d.count_alive()==3)
	for key in ["Attaque","Puissante","Esquive"]:
		var hits := 0
		for face in range(1,21):
			d.reset()
			d.heavy = false
			d.resolve(key,face)
			if d.foe.pv < 30: hits += 1
		assert(hits == {"Attaque":13,"Puissante":9,"Esquive":11}[key])
	d.reset()
	d.heavy = false
	d.resolve("Esquive",20)
	assert(d.foe.pv==26 and hero.pv==40)
	d.resolve("Puissante",20)
	assert(d.foe.pv==0 and d.count_alive()==0)
	d.reset()
	d.resolve("Attaque",1)
	assert(hero.pv==36)
	d.resolve("Défense",0)
	d.heavy = false
	d.resolve("Ennemi",12)
	assert(hero.pv==33 and not d.guard)
	d.resolve("Potion",0)
	assert(hero.pv==40 and hero.potions==1 and not d.available("Potion"))
	d.resolve("Esquive",1)
	assert(hero.pv==27)
	d.reset()
	assert(hero.potions==2 and hero.pv==40)
	assert(d.resolve("Fuite",1).replies==2 and d.destination=="")
	d.foe.pv = 20
	assert(d.count_alive()==2 and not d.available("Reddition"))
	d.foe.pv = 10
	assert(d.count_alive()==1 and d.available("Reddition"))
	d.foe.pv = 9
	assert(d.test("Persuader").y==14)
	d.foe.pv = 8
	assert(d.test("Persuader").y==12)
	d.resolve("Persuader",2)
	assert(not d.available("Persuader") and d.available("Corrompre"))
	d.resolve("Corrompre",0)
	assert(hero.couronnes==30 and d.destination=="peace")
	d.reset()
	assert(hero.couronnes==50 and d.available("Persuader"))
	for perception in [1,5,10]:
		d.reset()
		hero.perception = perception
		d.heavy = true
		assert(d.hint().contains("puissante") and d.test("Ennemi").x==4)
		assert(d.test("Esquive").x==8 and d.test("Fuite").x==4)
		d.resolve("Esquive",6)
		assert(d.foe.pv==22 and hero.pv==40)
		d.resolve("Défense",0)
		d.resolve("Ennemi",8)
		assert(hero.pv==34 and d.foe.pv==18 and d.test("Attaque").x==4 and d.test("Puissante").x==4)
	for face in [1,3,8,20]:
		d.reset()
		d.heavy = true
		d.resolve("Défense",0)
		d.resolve("Ennemi",face)
		assert(d.foe.pv==26 and not d.guard)
	d.reset()
	hero.pv = 1
	d.heavy = true
	d.resolve("Défense",0)
	d.resolve("Ennemi",8)
	assert(hero.pv==0 and d.foe.pv==30)
	d.config.initiative = "ambush"
	d.config.detection = 10
	for i in 50:
		d.reset()
		assert(d.opening and not d.heavy)
	for hp in [10,11]:
		hero.pv = hp
		var wounded := Duel.new(hero,config)
		wounded.reset()
		hero.pv = 1
		assert(wounded.lethal()==(hp==10))
	print("D20 PASS")
	quit()

func check_special_rules(hero: Dictionary, config: Dictionary) -> void:
	var d := Duel.new(hero.duplicate(true),config.duplicate(true))
	d.config.marrek = true
	for move in ["Attaque","Puissante","Esquive"]:
		for change in ["Défense","Potion","Persuader","Esquive" if move!="Esquive" else "Attaque"]:
			d.reset()
			d.heavy = false
			var base := d.test(move).x
			for i in 4:
				assert(d.test(move).x == base - (4 if i>=2 else 0))
				d.resolve(move,2)
				d.resolve("Ennemi",2)
			assert(d.test("Défense").x == 4)
			d.resolve(change,2)
			assert(not d.predictable(move) and d.test(move).x==base)
	d.reset()
	assert(d.streak==0 and d.repeated=="")
	d.config.erase("marrek")
	d.config.bell_cycle = true
	for face in [2,20]:
		d.reset()
		for i in range(1,10):
			d.turn = i
			d.prepare()
			assert(d.hand_raised() == (i%3==2))
			assert(d.heavy == (i%3==0 and not (i==3 and face==20)))
			if i==2:
				var response := d.resolve("Puissante",face)
				assert(response.replies == (0 if face==20 else 1))
				assert(d.hand_raised() == (face==2))
			else:
				d.resolve("Attaque",2)
			assert(d.streak==0)
	d.reset()
	assert(d.turn==1 and not d.heavy and not d.hand_raised() and d.interrupted_turn==0)

func check_opportunity(hero: Dictionary, config: Dictionary) -> void:
	var d := Duel.new(hero.duplicate(true),config.duplicate(true))
	for action in ["Attaque","Puissante","Défense","Potion","Esquive","Persuader","Fuite"]:
		d.reset()
		d.heavy = true
		d.resolve("Défense",0)
		assert(not d.opportunity)
		d.resolve("Ennemi",15)
		assert(d.opportunity and d.test("Puissante").x==4 and d.foe.pv==26)
		d.heavy = false
		d.resolve(action,8)
		assert(not d.opportunity and d.test("Puissante").x==0)
		if action=="Puissante": assert(d.foe.pv==13)
	for power in [true,false]:
		for face in [2,20]:
			d.reset()
			d.heavy = power
			d.resolve("Esquive",face)
			assert(d.opportunity == (power and face==20))
	d.reset()
	d.heavy = true
	d.hero.pv = 1
	d.resolve("Défense",0)
	d.resolve("Ennemi",20)
	assert(not d.opportunity)
	d.config.marrek = true
	d.reset()
	d.heavy = true
	d.resolve("Esquive",20)
	d.resolve("Esquive",20)
	assert(d.opportunity and d.predictable("Esquive") and d.test("Esquive").x==4)
	d.resolve("Puissante",2)
	assert(not d.opportunity and not d.predictable("Esquive"))
	d.rematch()
	assert(d.rematch_bonus==0 and not d.opportunity)
	d.config.erase("marrek")
	d.config.bell_cycle = true
	d.config.strike = "bell"
	d.initial.approche_sonneur = "bras"
	for attempt in 6:
		if attempt==0: d.reset()
		else: d.rematch()
		var bonus := mini(attempt,Duel.REMATCH_CAP)
		assert(d.rematch_bonus==bonus and not d.opportunity and d.turn==1)
		assert(d.test("Attaque").x==4+bonus and d.test("Puissante").x==bonus)
		assert(d.test("Ennemi").x==4 and d.test("Fuite").x==4 and d.test("Persuader").x==3)
		d.turn = 3
		d.prepare()
		assert(d.test("Esquive").x==10+bonus)
		d.resolve("Esquive",20)
		d.turn += 1
		d.prepare()
		assert(d.opportunity and d.test("Puissante").x==4+bonus and d.test("Esquive").x==4+bonus)
		d.resolve("Puissante",2)
		d.turn += 1
		d.prepare()
		d.resolve("Puissante",12)
		assert(d.interrupted_turn==6 and not d.opportunity)
