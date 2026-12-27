extends Node

var story
var layout
var game
var failures := 0
var base: Dictionary
var visited := {}

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(story.get_current_scene_id()+" "+message)

func reset() -> void:
	story.restore(base.duplicate(true))

func play(path: String) -> void:
	var prefix: String = story.get_current_scene_id().left(3)
	for step in path.split(" "):
		var target: String = prefix+step.get_slice("/",0)
		var face := int(step.get_slice("/",1))
		var id: String = story.get_current_scene_id()
		if id == prefix+"carte":
			var atlas = layout._atlas
			if not atlas.actions.has(target):
				check(false,"Destination absente "+target)
				return
			atlas.pins[target].pressed.emit()
			atlas.go.pressed.emit()
		elif story._in_continue_mode:
			story.select_choice(0)
		else:
			var index := -1
			for i in story._current_choices.size():
				var choice: Dictionary = story._current_choices[i]
				if step.get_slice_count("/") == 3 and i != int(step.get_slice("/",2)):
					continue
				if choice.get("next","") == target or target in [choice.get("roll",{}).get("success_next",""),choice.get("roll",{}).get("failure_next","")]:
					index = i
					break
			if index < 0:
				check(false,"Choix absent "+target)
				return
			story.select_choice(index)
			if not story._pending_roll.is_empty():
				var die = story.session.get_child(-1)
				check(face > 0 and not die.roll.get("practice",false),"Jet réel")
				await die.landed(face)
				die.keep.pressed.emit()
		if story.get_current_scene_id() != target:
			check(false,"Attendu "+target)
			return
		visited[target] = true
		if target in ["i1_bandits","i2_pillards",prefix+"carte"]:
			continue
		await get_tree().process_frame
		await get_tree().process_frame
		var spread = layout._spread
		if target == "i1_refus_route":
			check(not spread._body.get_parsed_text().begins_with("mains."), "Phrase des rênes coupée")
		check(spread.continuation.is_empty(),"Suite inattendue")
		check(spread._choices.size.y <= spread._actions.size.y+1 or spread.is_linear,"Choix coupés")
		check(spread._body.get_content_height() <= spread._body.size.y+1,"Texte coupé")
		if prefix == "i2_":
			for column in [spread._left,spread._body]:
				check(column.get_content_height() >= 120 and column.get_content_height() <= column.size.y+1,"Hauteur de page")
		check(story.vars.couronnes >= 0 and story.vars.potions <= 3,"Ressources")

func _ready() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).carte_souper
	game = load("res://scenes/story/game_demo.tscn").instantiate()
	story = game.get_node("NarrativeController")
	story.preview_id = base.scene
	story.preview_state = base
	add_child(game)
	layout = game._book._layout
	layout._page_flip.enabled = false
	story.session.file_path = "user://detours_test_%d.json" % Time.get_ticks_usec()
	var routes := {
		"peage recu collecteur dispute route_libre carte":"libre",
		"peage patures/20 pre_libre carte":"patures",
		"peage sifflet/1 barriere refus_route/1 passage_paye carte":"couple",
		"peage barriere menace_route/20 route_libre carte":"libre",
		"peage recu collecteur repli carte":"bloque"
	}
	for path in routes:
		reset()
		await play(path)
		check(story.vars.get("peage") == routes[path],"Issue du péage")
		check(story.vars.couronnes == base.vars.couronnes - (8 if routes[path] == "couple" else 0),"Prix du passage")
		check(not layout._atlas.actions.has("i1_peage"),"Péage déjà joué")
		await play("derniere souper")
	reset()
	await play("forge chutes clous_rates/1 chutes coupe_ratee/1 chutes gabarit forge_issue etabli carte moulin tasses anneaux marche_moulin carte peage repli carte")
	check(story.vars.get("fer") == "deux" and story.vars.get("initiales_moulin") == 1,"Indices après deux échecs")
	story.session._save()
	reset()
	check(story.session._load_save(),"Reprise des détours")
	for key in ["i1_peage","i1_forge","i1_moulin"]:
		check(not layout._atlas.actions.has(key),"Détour proposé deux fois")
	var notes := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i1_carte"))
	check(notes.contains("Margot") and not notes.contains("Hugues"),"Moulin avant Ysilde")
	reset()
	await play("moulin tasses marche_moulin carte forge acompte forge_issue etabli etabli etabli etabli carte")
	check(story.vars.potions == 3 and story.vars.couronnes == base.vars.couronnes+5-36,"Achats")
	for face in [1,2,18,20]:
		reset()
		story.vars.arme = "Rapière"
		await play("forge etabli offre/"+str(face))
		check(story.vars.get("tarif") == {1:70,2:60,18:45,20:35}[face],"Tarif du fer")
		story.select_choice(0)
		check((story.vars.arme == "Épée longue") == (face == 20),"Équipement")
		for choice in story._current_choices:
			check(not choice.has("roll"),"Marchandage unique")
	reset()
	await play("forge chutes forge_issue/20/1 etabli carte")
	check(story.vars.get("solution_fer") == "intelligence","Découpe")
	reset()
	await play("forge chutes forge_issue/20/0 etabli carte")
	check(story.vars.get("solution_fer") == "eloquence","Clous")
	reset()
	await play("forge acompte rembourser forge_issue/0/1 etabli carte")
	check(story.vars.get("fer") == "fers","Remboursement de l’homme aux gonds")
	reset()
	await play("forge acompte rembourser forge_issue etabli carte")
	check(story.vars.get("fer") == "gonds","Remboursement")
	reset()
	await play("forge chutes gabarit rembourser chutes gabarit rembourser forge_issue etabli carte")
	check(story.vars.get("fer") == "gonds" and story.vars.couronnes == base.vars.couronnes, "Gabarit puis remboursement sans dépense du chasseur")
	for coins in [4,40]:
		reset()
		story.vars.perception = 5
		story.vars.potions = 1
		story.vars.couronnes = coins
		await play("peage barriere refus_route/1 soin_route route_libre carte")
		check(story.vars.get("fin_peage") == "soin","Soins distingués du combat")
		check(story.vars.potions == 0 and story.vars.couronnes == coins and story.vars.peage == "libre","Soins contre le passage")
	for order in ["deux","fers","gonds","mensonge","aucun"]:
		var morning: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i2_matin_trois
		morning.vars.fer = order
		story.restore(morning)
		var page = layout._spread
		var prose: String = page._left.get_parsed_text()+page._body.get_parsed_text()
		check(page.continuation.is_empty() and prose.contains("gonds") == (order in ["deux","gonds"]) and prose.contains("mules") == (order in ["deux","fers"]) and prose.contains("paie") == (order == "mensonge"),"Répercussion de la forge "+order)
	reset()
	await play("peage barriere bandits")
	var arena = game._combat_panel.hunter
	var duel = arena.duel
	game._combat_panel._open_page(true)
	await get_tree().process_frame
	var rules = game._combat_panel._content
	check(rules.get_parsed_text().contains("une esquive réussie") and rules.get_content_height() <= rules.size.y, "Règles du duel (%s / %s)" % [rules.get_content_height(),rules.size.y])
	game._combat_panel._close_page()
	check(duel.count_alive() == 3,"Trois bandits")
	duel.resolve("Persuader",20)
	check(duel.destination == "i1_debande","Trêve")
	duel.reset()
	duel.resolve("Fuite",20)
	check(duel.destination == "i1_echappee","Fuite critique")
	arena.leave(duel.destination)
	await get_tree().process_frame
	var escape_page = layout._spread
	var question := "Vous voyez le trou dans le mur ? demandez-vous au cocher"
	check(escape_page._left.get_parsed_text().contains(question) or escape_page._body.get_parsed_text().contains(question), "Incise du cocher isolée")
	await play("pre_libre carte")
	reset()
	await play("peage barriere bandits")
	arena = game._combat_panel.hunter
	duel = arena.duel
	duel.reset()
	duel.foe.pv = 10
	check(duel.available("Reddition") and duel.count_alive() == 1,"Reddition")
	duel.resolve("Attaque",20)
	check(duel.foe.pv == 0,"Victoire")
	arena.leave(duel.config.victory_next)
	await play("route_libre carte")
	reset()
	story.vars.couronnes = 2
	await play("peage barriere bandits")
	arena = game._combat_panel.hunter
	story.vars.pv = 0
	arena.end_duel()
	check(story.vars.pv == 5,"Défaite non mortelle")
	story.select_choice(0)
	await play("carte")
	check(story.vars.couronnes == 0 and story.vars.get("peage") == "defaite","Perte plafonnée")
	check(str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i1_carte")).contains("femme aux chaises"),"Carnet rendu après la défaite")
	await day_three()
	await church()
	await lise()
	DirAccess.remove_absolute(story.session.file_path)
	print("Détours, ",visited.size()," destinations, erreurs ",failures)
	get_tree().quit(int(failures > 0))

func day_three() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i2_carte
	var mill := [
		"moulin registre anneaux signatures emprunt hugues clou carte",
		"moulin registre somme/1 anneaux signatures emprunt liasse carte",
		"moulin registre emprunt/20 silence carte",
		"moulin registre somme/1 signatures emprunt hugues clou carte",
		"moulin registre signatures emprunt liasse carte",
		"moulin registre emprunt/20 silence carte"
	]
	var water := [
		"lavoir roue frein/20 berge carte",
		"lavoir roue vanne/20 berge carte//1",
		"lavoir roue trappe panier berge carte",
		"lavoir roue chute/1/0 trappe panier berge carte//1",
		"lavoir roue chute/1/1 trappe panier berge carte",
		"lavoir renfort carte"
	]
	for i in 6:
		reset()
		story.vars.moulin_visite = int(i > 1)
		story.vars.initiales_moulin = int(i > 2)
		story.vars.botte_recousue = i%2
		story.vars.pv = 2 if i == 3 else 10
		story._play_scene("i2_place")
		await play("perron carte")
		var paths := [mill[i],water[i],"aubin sentier carte"]
		if i >= 3:
			paths.reverse()
		for j in 3:
			await play(paths[(i+j)%3])
			if story.get_current_scene_id() != "i2_carte":
				return
			check(layout._atlas.actions.size() == 4-j,"Retrait du détour terminé")
			story.session._save()
			check(story.session._load_save() and layout._atlas.actions.size() == 4-j,"Reprise de la place")
		check(story.vars.pv == (1 if i==3 else (8 if i==4 else 10)),"Chute sans décès")
		check(story.vars.sort_alliances == ["acte","lettres","silence"][i%3],"Sort des lettres")
		var journal := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i2_carte"))
		check(journal.contains("au-dessus de son lit") == (i%3==0),"Nom au-dessus du lit")
		check(journal.contains("Ouvrez…") == (i in [0,2,4]),"Écho facultatif")
		await play("fin_visites carte")

func page_text() -> String:
	var spread = layout._spread
	return spread._left.get_parsed_text()+" "+spread._body.get_parsed_text()

func church() -> void:
	var entrances := ["plateau descente/20 pupitre","plateau bruit/1 convocation_j3 pupitre","plateau convocation_j3 pupitre"]
	var exits := ["retrait_cellule carte","chemise_bleue refus_garcon releve_karn mathilde libre_garcon carte","chemise_bleue refus_garcon releve_karn mathilde promesse_garcon cle_rendue carte","chemise_bleue refus_garcon releve_karn mathilde voyage_garcon cle_rendue carte"]
	for entry in entrances:
		for i in exits.size():
			for copy in [true,false]:
				reset()
				story.vars.dates_tobin = int(copy)
				await play(entry+(" seuil_cellule/0/0 " if copy else " seuil_cellule/0/1 ")+exits[i])
				check(story.vars.get("ordre_detention",0) == int(copy), "Copie indépendante")
				check(story.vars.get("choix_garcon","") == ["","libre","promesse","voyage"][i],"Réponse au prisonnier")
				check(story.get_current_scene_id()=="i2_carte" and not layout._atlas.actions.has("i2_plateau"),"Visite unique")
				await play("fin_visites main")
				check(page_text().contains("vous mentez"),"Mensonge après avoir entendu le garçon")
				await play("abri")
				check(page_text().contains("signature de Mortemer") == copy,"Copie montrée uniquement si disponible")
				check(page_text().contains("lu le nom de Perrine") == (i == 0),"Témoignage sans rencontre")
	reset()
	await play("plateau bruit/1 carte")
	check(not story.vars.has("ordre_detention"),"Retrait sans preuve")
	await play("fin_visites main")
	check(not page_text().contains("vous mentez"),"Retrait avant le pupitre")

func lise() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i2_perron
	var routes := ["malle voisin tampon fournil carte","malle barrer recul/20/0 fournil carte","malle barrer recul/20/1 fournil carte","malle barrer bourse/1/1 fournil carte","malle barrer couteaux/1 bourse fournil carte","malle carte","carte"]
	for i in routes.size():
		reset()
		story.vars.tampon_lise = int(i==0)
		if i<4:
			story.vars.peage = "libre"
			story.vars.fin_peage = ["dispute","menace","combat","soin"][i]
		await play(routes[i])
		check(story.vars.get("malle_lise") == ("intacte" if i<3 else ("bourse" if i<5 else "perdue")),"Sort de la malle")
	for action in ["Fuite","défaite","Persuader","Reddition","victoire"]:
		reset()
		await play("malle barrer pillards")
		var arena = game._combat_panel.hunter
		var duel = arena.duel
		check(arena.headline.text.contains("2 pillards"),"Nom du groupe")
		check(duel.count_alive()==2,"Deux pillards")
		if action == "défaite":
			story.vars.pv = 0
			arena.end_duel()
			story.select_choice(0)
		elif action == "victoire":
			arena.leave(duel.config.victory_next)
		else:
			if action == "Reddition":
				duel.foe.pv = 3
			duel.resolve(action,20)
			arena.leave(duel.destination)
		check(story.vars.pv > 0,"Ruelle non mortelle")
		var lost: bool = action in ["Fuite","défaite"]
		await play("carte" if lost else "fournil carte")
		check(story.vars.get("malle_lise") == ("perdue" if lost else "intacte"),"Combat et malle "+action)
