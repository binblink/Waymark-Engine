extends SceneTree

const Duel = preload("res://scripts/combat/hunter_duel.gd")

func _initialize() -> void:
	var hero := {"pv":40,"pv_max":40,"agilite":4,"force":5,"perception":5,"arme":"Épée",
		"armure":"Armure légère","talent":"Riposte","potions":2,"eloquence":3,"couronnes":50}
	var config := {"enemy":{"pv":30,"force":4,"agilite":4,"weapon":5,"armor":1},
		"group":3,"flee":"road","dialogue":{"*":{"Persuader":{"dc":14,"next":"peace"},
		"Corrompre":{"price":20,"next":"peace"},"Reddition":{"next":"peace"}}}}
	var bell := config.duplicate(true)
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
		assert(hero.pv==34 and d.foe.pv==18 and d.test("Attaque").x==4 and d.test("Puissante").x==0)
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
