extends Node

var story
var layout
var game
var failures := 0
var base: Dictionary
var visited := {}
var read_prefix := ""

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(story.get_current_scene_id()+" "+message)

func reset() -> void:
	read_prefix = ""
	story.restore(base.duplicate(true))

func play(path: String) -> void:
	var prefix: String = story.get_current_scene_id().left(3)
	for step in path.split(" "):
		read_prefix = ""
		var target: String = step.get_slice("/",0)
		if not target.begins_with("i3_") and not target.begins_with("i4_"):
			target = prefix+target
		var face := int(step.get_slice("/",1))
		var id: String = story.get_current_scene_id()
		if id in [prefix+"carte","i2_carte_quatre"]:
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
				if choice.get("next","") == target or (face > 0 and target in [choice.get("roll",{}).get("success_next",""),choice.get("roll",{}).get("failure_next","")]):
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
		if target in ["i3_ordre","i3_refus_public","i3_delai","i3_retrait","i3_arrestation","i3_garde_route","i3_garde_foret","i3_ecuries","i3_ravin"]:
			check_marrek(target)
		if target in ["i4_duel","i3_chasseuse","i3_garde_route","i3_garde_foret","i1_bandits","i2_pillards","i2_meute","i2_garde_veyr","i2_patrouille","i2_carte_quatre",prefix+"carte"]:
			continue
		await get_tree().process_frame
		await get_tree().process_frame
		var spread = layout._spread
		if target in ["i4_tirage","i4_attente","i4_bilan","i4_pari","i4_prix"]:
			check(story._in_continue_mode and spread._arrow.visible and not spread._actions.visible,"Tour de page au clocher")
		if target == "i4_tirage":
			check(page_text().contains("en bas de cet escalier"),"Refus avant de voir Constance")
		if target == "i4_tabouret":
			check(page_text().contains("l’homme à la charrette") and page_text().contains("Sa femme tend un pied"),"Souliers rendus au Sanglier")
			check(page_text().contains("le tanneur vient chercher sa fille"),"Mathilde retrouve son père")
			check(page_text().contains("paume")==bool(story.vars.get("etal_couvert",0)),"La pierre dépend de l’étal")
		if target == "i4_manoir_fin":
			var carried: bool = story.vars.get("registre",0) or story.vars.get("registre_remis",0)
			var deposit: bool = carried and story.vars.fin_karn in ["gardien","sonneur"]
			check(page_text().contains("grand livre sur le bureau")==deposit,"Le registre est déposé dès le retour seulement après une relève")
		if target == "i4_dette":
			check(page_text().contains("pose le registre des biens confisqués devant son père"),"Présentation du registre à Gaspard")
			check(page_text().contains("qu’il manquait")== (story.vars.voie_registre=="vol"),"Gaspard découvre le vol au moment des comptes")
		if target in ["i2_sergent","i2_familles","i2_silence_huile"]:
			var transfer := "tendez le reçu" if target=="i2_sergent" else "rendez le reçu"
			check(page_text().contains(transfer)==bool(story.vars.get("recu_paye",0)),"Remise après la décision")
		if target == "i2_double_paie":
			var compared := page_text()
			var negotiated: bool = not story.vars.get("recu_paye",0) and not story.vars.get("copie_lampiste",0)
			check(compared.contains("Il le retire") == negotiated,"Pouce uniquement après négociation")
			check(compared.find("Il le retire") < compared.find("comparez les deux signatures"),"Signature dégagée avant comparaison")
			check(not compared.contains("rendez le papier"),"Garder la preuve")
			check(page_text().contains("Rendez-moi mes six couronnes") == bool(story.vars.get("recu_paye",0)),"Réclamation après paiement")
		if target in ["i2_chemise_bleue","i2_lavoir","i2_perron","i2_releve_poste","i4_portes","i4_marche","i4_panneau","i4_pierre","i4_tresse","i4_poignets","i2_lettres","i3_boiserie"]:
			check(spread._plate.visible and spread._plate.size.x==562,"Planche en pleine taille")
		if target in ["i3_etal","i3_sept","i3_dix_huit","i4_constance","i4_appel"]:
			check(spread._plate.visible and spread._plate.size.x >= 392,"Lisibilité de l’illustration "+target)
		if target == "i2_offres":
			check(page_text().contains("premier de la liste") == (story.vars.get("offres_reprises",0)==0),"Première offre uniquement")
		if target == "i3_gants":
			var late := bool(story.vars.get("passage_ecuries",0))
			check(page_text().contains("C’est tout lui")==late and page_text().contains("trouver un appui")!=late,"Échec adapté à l’arrivée")
			check(story._current_choices.size()==2 and not page_text().contains("index"),"Aucune seconde observation après échec")
		if target == "i3_signalement":
			check(page_text().contains("collé à l’écorce") and page_text().contains("Index"),"Signalement après réussite")
		if target == "i3_index":
			check(page_text().contains("remue l’index") and page_text().contains("Elle remonte le sentier"),"Preuve visible et départ de la chasseuse")
		if target == "i3_attelle":
			var assisted: bool = story.vars.get("preuve_ravin")=="gravure"
			check(page_text().contains("La chasseuse serre")==assisted and page_text().contains("Vous passez la bande")!=assisted,"Qui termine l’attelle")
		if target == "i3_breche":
			var skipped: bool = story.vars.sort_ravin=="ignore"
			check(page_text().contains("appelle encore")==skipped and page_text().contains("du pin")!=skipped,"Raccord après le ravin")
			check(page_text().contains("votre poignet"),"La laine de Colin")
		if target == "i2_doyen":
			check(page_text().contains("De la lecture") == bool(story.vars.get("registre",0)),"Mortemer et le registre")
		if target == "i2_mur_soir":
			var wall := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,target))
			check(wall.contains("Vivante, au clocher de Karn") and wall.contains("Constance a fait recommencer"),"Révélations du soir")
			check(wall.contains("La mère d’Éléonore. Vivante")==bool(story.vars.get("entretien_veyr",0) or story.vars.get("rencontre_garcon",0)),"Parenté connue")
			check(page_text().contains("une tombe") == (not story.vars.get("entretien_veyr",0) and not story.vars.get("rencontre_garcon",0)),"Découverte chez Ysilde")
		if target == "i2_gardienne":
			check(not str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,target)).contains("Une à chaque anniversaire"),"Fréquence des lettres encore inconnue")
			check(page_text().contains("le relevé") == (not story.vars.get("grille_ouverte",0)),"Accès au cimetière")
		if target == "i2_enclos":
			check(page_text().contains("Ceux de la nuit"),"Témoignage des bergers")
		if target == "i1_refus_route":
			check(not spread._body.get_parsed_text().begins_with("mains."), "Phrase des rênes coupée")
		await read_rest(spread)
		check(spread._choices.size.y <= spread._actions.size.y+1 or spread.is_linear,"Choix coupés")
		check(spread._body.get_content_height() <= spread._body.size.y+1,"Texte coupé")
		if prefix == "i2_" or target.begins_with("i4_"):
			for column in [spread._left,spread._body]:
				if not column.visible:
					continue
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
	if "--economie" in OS.get_cmdline_user_args():
		await economy()
		finish()
		return
	if "--eleonore" in OS.get_cmdline_user_args():
		await eleonore()
		finish()
		return
	if "--fins" in OS.get_cmdline_user_args():
		await finales()
		finish()
		return
	if "--sonneur" in OS.get_cmdline_user_args():
		await sonneur()
		finish()
		return
	if "--karn" in OS.get_cmdline_user_args():
		await karn()
		await eleonore()
		await sonneur()
		await finales()
		finish()
		return
	if "--ravin" in OS.get_cmdline_user_args():
		await ravin()
		finish()
		return
	if "--marrek" in OS.get_cmdline_user_args():
		await marrek()
		finish()
		return
	if "--manoir" in OS.get_cmdline_user_args():
		await manor()
		finish()
		return
	var routes := {
		"peage recu collecteur dispute caisse route_libre carte":"libre",
		"peage patures/20 pre_libre carte":"patures",
		"peage sifflet/1 barriere refus_route/1 passage_paye carte":"couple",
		"peage barriere menace_route/20 caisse route_libre carte":"libre",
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
	await play("forge commandes chutes clous_rates/1")
	check(story._current_choices.size()==3 and not page_text().contains("gabarit pour les gonds"),"Retour direct aux solutions après les clous")
	story.session._save()
	reset()
	check(story.session._load_save() and story._current_choices.size()==3 and story.vars.clous_tentes==1,"Reprise après le premier essai")
	await play("coupe_ratee/1")
	check(story._current_choices.size()==2 and not page_text().contains("gabarit pour les gonds"),"Deux solutions après les deux échecs")
	await play("gabarit forge_issue etabli carte moulin tasses anneaux marche_moulin carte peage repli carte")
	check(story.vars.get("fer") == "deux" and story.vars.get("initiales_moulin") == 1,"Indices après deux échecs")
	story.session._save()
	reset()
	check(story.session._load_save(),"Reprise des détours")
	for key in ["i1_peage","i1_forge","i1_moulin"]:
		check(not layout._atlas.actions.has(key),"Détour proposé deux fois")
	var notes := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i1_carte"))
	check(notes.contains("Margot") and not notes.contains("Hugues"),"Moulin avant Ysilde")
	reset()
	await play("moulin tasses marche_moulin carte forge commandes acompte forge_issue etabli etabli etabli etabli carte")
	check(story.vars.potions == 3 and story.vars.couronnes == base.vars.couronnes+5-36,"Achats")
	for face in [1,2,18,20]:
		reset()
		story.vars.arme = "Rapière"
		await play("forge commandes etabli offre/"+str(face))
		check(story.vars.get("tarif") == {1:70,2:60,18:45,20:35}[face],"Tarif du fer")
		story.select_choice(0)
		check((story.vars.arme == "Épée longue") == (face == 20),"Équipement")
		for choice in story._current_choices:
			check(not choice.has("roll"),"Marchandage unique")
	reset()
	await play("forge commandes chutes forge_issue/20/1 etabli carte")
	check(story.vars.get("solution_fer") == "intelligence","Découpe")
	reset()
	await play("forge commandes chutes forge_issue/20/0 etabli carte")
	check(story.vars.get("solution_fer") == "eloquence","Clous")
	reset()
	await play("forge commandes acompte rembourser forge_issue/0/1 etabli carte")
	check(story.vars.get("fer") == "fers","Remboursement de l’homme aux gonds")
	reset()
	await play("forge commandes acompte rembourser forge_issue etabli carte")
	check(story.vars.get("fer") == "gonds","Remboursement")
	reset()
	await play("forge commandes chutes gabarit rembourser chutes gabarit rembourser forge_issue etabli carte")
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
		check(page._plate.visible and page._plate.size.x >= 300, "Sacoche visible après la forge "+order)
		await read_rest(page)
		var prose: String = page_text()
		check(page.continuation.is_empty() and prose.contains("gonds") == (order in ["deux","gonds"]) and prose.contains("mules") == (order in ["deux","fers"]) and prose.contains("paie") == (order == "mensonge"),"Répercussion de la forge "+order)
	for price in [1,26,27,34,35]:
		for discount in [true,false]:
			reset()
			story.vars.merge({"couronnes":price,"fer":"deux" if discount else "gonds","prix_fer":0},true)
			story._play_scene("i1_etabli")
			var bargain: bool = story._current_choices.any(func(c): return c.text.begins_with("Négocier"))
			check(bargain==(price>=(27 if discount else 35)),"Budget minimal à la forge")
			if price==1: check(page_text().contains("1 couronne.") and not page_text().contains("1 couronnes"),"Singulier")
	reset()
	await play("peage barriere bandits")
	var arena = game._combat_panel.hunter
	var duel = arena.duel
	game._combat_panel._open_page(true)
	await get_tree().process_frame
	var rules = game._combat_panel._content
	check(rules.get_parsed_text().contains("esquive à +4") and rules.get_parsed_text().contains("Jamais deux de suite") and rules.get_content_height() <= rules.size.y, "Règles du duel (%s / %s)" % [rules.get_content_height(),rules.size.y])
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
	for price in [1,26,27,34,35]:
		for discount in [true,false]:
			reset()
			story.vars.merge({"couronnes":price,"fer":"deux" if discount else "gonds","prix_fer":0},true)
			story._play_scene("i1_etabli")
			var bargain: bool = story._current_choices.any(func(c): return c.text.begins_with("Négocier"))
			check(bargain==(price>=(27 if discount else 35)),"Budget minimal à la forge")
			if price==1: check(page_text().contains("1 couronne.") and not page_text().contains("1 couronnes"),"Singulier")
	reset()
	await play("peage barriere bandits")
	arena = game._combat_panel.hunter
	duel = arena.duel
	duel.reset()
	duel.foe.pv = floori(duel.foe.pv_max/3.0)
	check(duel.available("Reddition") and duel.count_alive() == 1,"Reddition")
	duel.resolve("Attaque",20)
	check(duel.foe.pv == 0,"Victoire")
	arena.leave(duel.config.victory_next)
	await play("caisse route_libre carte")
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
	await economy()
	await day_three()
	await church()
	await lise()
	await day_four()
	await manor()
	await marrek()
	await ravin()
	await karn()
	await eleonore()
	await sonneur()
	await finales()
	finish()

func economy() -> void:
	var states: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	base = states.carte_souper
	for price in [52,60]:
		reset()
		story.vars.merge({"couronnes":price,"arme":"Épée courte","force":4},true)
		await play("forge commandes chutes gabarit forge_issue etabli" if price==52 else "forge commandes etabli")
		check(page_text().contains("7 → 9"),"Comparer sans négocier")
		check(story._current_choices[1].text.contains(str(price)),"Prix ferme au comptoir")
		await play("etabli/0/1 carte retour_forge")
		check(story.vars.couronnes==0 and story.vars.arme=="Épée longue" and not story.vars.get("prix_fer",0),"Prix ferme sans jet")
		check(story._current_choices.size()==1,"Aucun second achat d’épée")
	for face in [1,2,18,20]:
		reset()
		story.vars.merge({"couronnes":37,"arme":"Épée courte","force":4},true)
		await play("forge commandes chutes gabarit forge_issue etabli offre/"+str(face))
		var price: int = {1:62,2:52,18:37,20:27}[face]
		check(story.vars.tarif==price and page_text().contains("7 → 9"),"Remise unique et dégâts du Traqueur")
		check(story._current_choices.size()==(2 if price<=37 else 1),"Prix accessible ou non")
		await play("etabli carte")
		if price<=37:
			check(story.vars.couronnes==37-price and story.vars.arme=="Épée longue","Achat au prix négocié")
			await play("retour_forge")
			check(not page_text().contains("repose sur le comptoir"),"Épée déjà vendue")
			continue
		await play("peage recu collecteur dispute caisse route_libre/0/1 carte")
		check(story.vars.couronnes==61 and story.vars.caisse_peage=="gardee","Trois reçus")
		story.session._save()
		story.vars.clear()
		check(story.session._load_save(),"Retour au comptoir après sauvegarde")
		await play("retour_forge")
		for option in story._current_choices:
			check(not option.has("roll"),"Pas de seconde négociation")
		await play("offre")
		check(story.vars.tarif==price and story._current_choices.size()==(2 if price==52 else 1),"Prix conservé")
		await play("etabli carte derniere souper")
		check(page_text().contains("vingt-quatre") and story.vars.couronnes==(9 if price==52 else 61),"Berthe et le marchand de sel")
	reset()
	story.vars.merge({"couronnes":37,"arme":"Épée"},true)
	await play("forge commandes etabli offre/2 etabli carte peage barriere menace_route/20 caisse route_libre/0/1 carte retour_forge offre etabli")
	check(story.vars.couronnes==1 and story.vars.arme=="Épée longue","Achat à soixante après intimidation")
	reset()
	await play("forge commandes acompte forge_issue etabli carte retour_forge")
	check(page_text().contains("couleur de la mule") and story.vars.couronnes==base.vars.couronnes+5,"Mensonge payé une seule fois")
	await play("etabli")
	check(not page_text().contains("couleur de la mule") and story.vars.potions==1,"La réaction ne se répète pas à l’achat")
	for price in [1,26,27,34,35]:
		for discount in [true,false]:
			reset()
			story.vars.merge({"couronnes":price,"fer":"deux" if discount else "gonds","prix_fer":0},true)
			story._play_scene("i1_etabli")
			var bargain: bool = story._current_choices.any(func(c): return c.text.begins_with("Négocier"))
			check(bargain==(price>=(27 if discount else 35)),"Budget minimal à la forge")
			if price==1: check(page_text().contains("1 couronne.") and not page_text().contains("1 couronnes"),"Singulier")
	reset()
	await play("peage barriere bandits")
	var arena = game._combat_panel.hunter
	arena.duel.resolve("Persuader",20)
	arena.leave(arena.duel.destination)
	await play("caisse route_libre carte derniere souper")
	check(story.vars.caisse_peage=="rendue" and story.vars.couronnes==base.vars.couronnes and page_text().contains("rendu l’argent"),"Remboursement après persuasion")
	base = states.i2_perron
	reset()
	story.vars.merge({"peage":"libre","fin_peage":"dispute","caisse_peage":"gardee","tampon_lise":1},true)
	await play("malle")
	check(page_text().contains("notre caisse") and not page_text().contains("les voleurs"),"Les pillards reconnaissent le chasseur")
	await play("barrer")
	check(page_text().contains("les voleurs") and page_text().contains("vingt-quatre"),"Reproche après interception")
	base = states.i2_matin_quatre
	for stock in [[24,0],[11,0],[12,3]]:
		reset()
		story.vars.merge({"couronnes":stock[0],"potions":stock[1]},true)
		await play("bibliotheque fiole_quatre")
		check(story._current_choices.size()==(2 if stock==[24,0] else 1),"Prix et capacité chez Ysilde")
		if stock==[24,0]:
			await play("voiture/0/1 marches_quatre prime carte_quatre")
			story.session._save()
			story.vars.clear()
			check(story.session._load_save(),"Reprise après achat du matin")
			await play("enclos abandon_loups retour_loups")
			check(story.vars.couronnes==12 and story.vars.potions==1 and story._current_choices.size()==1,"Fiole du matin")
	base = states.i2_carte_quatre
	for before in [true,false]:
		reset()
		story.vars.merge({"couronnes":0,"potions":0},true)
		await play("enclos empreinte meute")
		arena = game._combat_panel.hunter
		arena.duel.foe.pv = 0
		arena.end_duel()
		story.select_choice(0)
		await play("retour_loups")
		await play("achat_gue soins_quatre" if before else "soins_quatre achat_gue")
		story.session._save()
		story.vars.clear()
		check(story.session._load_save() and story._current_choices.size()==1,"Stock unique après reprise")
		check(story.vars.potion_ysilde_j4 and story.vars.soins_ysilde_j4 and story.vars.couronnes==0 and story.vars.potions==1,"Prime dépensée, soin gratuit distinct")

func finish() -> void:
	DirAccess.remove_absolute(story.session.file_path)
	print("Détours, ",visited.size()," destinations, erreurs ",failures)
	get_tree().quit(int(failures > 0))

func day_three() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i2_carte
	var mill := [
		"moulin registre anneaux signatures emprunt hugues clou carte",
		"moulin registre somme/1 anneaux signatures emprunt liasse carte",
		"moulin registre anneaux/20 signatures emprunt silence carte",
		"moulin registre somme/1 signatures emprunt hugues clou carte",
		"moulin registre signatures emprunt liasse carte",
		"moulin registre signatures/20 emprunt silence carte"
	]
	var water := [
		"lavoir grille_lavoir roue frein/20 berge carte",
		"lavoir grille_lavoir roue vanne/20 berge carte//1",
		"lavoir grille_lavoir roue trappe panier berge carte",
		"lavoir grille_lavoir roue chute/1/0 trappe panier berge carte//1",
		"lavoir grille_lavoir roue chute/1/1 trappe panier berge carte",
		"lavoir grille_lavoir renfort carte"
	]
	for i in 6:
		reset()
		story.vars.moulin_visite = int(i > 1)
		story.vars.initiales_moulin = int(i > 2)
		story.vars.botte_recousue = i%2
		story.vars.pv = 2 if i == 3 else 10
		story._play_scene("i2_place")
		await play("releve_poste perron carte")
		var paths := [mill[i],water[i],"aubin talons sentier carte"]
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

func read_rest(spread: GrimoireSpread) -> void:
	read_prefix = ""
	while not spread.continuation.is_empty():
		read_prefix += spread._left.get_parsed_text()+" "+spread._body.get_parsed_text()+" "
		check(spread._arrow.visible and not spread._actions.visible,"Suite avant les choix")
		for col in [spread._left,spread._body]:
			if col.visible: check(col.get_content_height()<=col.size.y+1,"Texte de la première page")
		var remain := spread.continuation.length()
		spread._arrow.pressed.emit()
		await get_tree().process_frame
		await get_tree().process_frame
		check(spread.continuation.length()<remain and not spread._plate.visible,"Suite sans nouvelle illustration")

func page_text() -> String:
	var spread = layout._spread
	return (read_prefix+spread._left.get_parsed_text()+" "+spread._body.get_parsed_text()+" "+spread.continuation).strip_edges()

func church() -> void:
	var entrances := ["plateau descente/20 pupitre","plateau bruit/1 convocation_j3 pupitre","plateau convocation_j3 pupitre"]
	var exits := ["retrait_cellule carte","chemise_bleue banc refus_garcon releve_karn mathilde libre_garcon carte","chemise_bleue banc refus_garcon releve_karn mathilde promesse_garcon cle_rendue carte","chemise_bleue banc refus_garcon releve_karn mathilde voyage_garcon cle_rendue carte"]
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
				var book := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i2_main"))
				check(book.contains("Je lui ai fait signe que non. Je mentais."),"Mensonge au carnet")
				check(book.contains("Je l’ai entendu derrière la porte.")==(i==0),"Garçon entendu seulement")
				check(book.contains("la place du garçon.")==(i in [2,3]),"Question à Aldren")
				await play("abri souper")
				var dinner := page_text()
				check(dinner.contains("toujours rien") == (i==0),"Relance sur Éléonore sans entretien")
				check(dinner.contains("fait sortir") == (i == 1),"Évasion racontée à Ysilde")
				check(dinner.contains("laisser mourir") == (i in [2,3]),"Paroles du garçon resté en cellule")
				if i != 0:
					check(dinner.find("signature de Mortemer") < dinner.find("Constance est vivante"),"Ordre avant Constance")
					check(dinner.find("Ça va refroidir") > dinner.find("retrouver sa mère"),"Ysilde clôt la conversation")
				check(page_text().contains("Constance est vivante") == (i != 0),"Constance seulement après l’entretien")
				check(page_text().contains("retrouver sa mère") == (i != 0),"Hypothèse sur Éléonore")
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
		var line: String = {"intacte":"Même la bourse","bourse":"emporté la bourse","perdue":"repartis avec sa malle"}[story.vars.malle_lise]
		check(str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,story.get_current_scene_id())).contains(line),"Malle au carnet")
	reset()
	story.vars.peage = "defaite"
	story.vars.fin_peage = "combat"
	await play("malle")
	check(page_text().contains("type du fossé") and not page_text().contains("coup de main"),"Reconnaissance après défaite")
	await play("barrer recul/20/0 fournil")
	check(page_text().contains("route du sud"),"Signalement à Lise")
	for action in ["Fuite","défaite","Persuader","Reddition","victoire"]:
		reset()
		await play("malle barrer pillards")
		var arena = game._combat_panel.hunter
		var duel = arena.duel
		check(arena.headline.text.contains("2 pillards") or (duel.heavy and arena.headline.text=="Attention !" and arena.note.text==duel.config.gesture),"Groupe ou geste annoncé")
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

func day_four() -> void:
	var starts: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	base = starts.i2_matin_quatre
	for i in 7:
		reset()
		story.vars.peage = "defaite" if i==6 else ("libre" if i in [3,5] else "couple")
		story.vars.malle_lise = ["intacte","bourse","perdue","perdue",0,"perdue","perdue"][i]
		story.vars.lise_ignoree = int(i==3)
		story.vars.choix_garcon = ["libre","promesse","voyage",0,0,"libre",0][i]
		story.vars.rencontre_garcon = int(i<3 or i==5)
		story.vars.garcon_entendu = int(i==3)
		story.vars.bottes_vues = i%2
		await play("bibliotheque")
		check(page_text().contains("Au clocher") == (i<3 or i==5),"Manoir selon le garçon")
		await play("fiole_quatre voiture")
		check(page_text().contains("signalement") == (i in [2,5,6]),"Reconnaître les voleurs")
		check(page_text().contains("hommes du péage") == (i in [5,6]),"Péage seulement après confrontation")
		check(page_text().contains("banquettes") == (i in [0,5]),"Fouille après évasion")
		check(page_text().contains("Deux épis") == (i==0),"Pain de Lise")
		check(page_text().contains("ficelle") == (i==1),"Bourse perdue")
		await play("marches_quatre")
		check(page_text().contains("Pour trois") == (i in [0,5]),"La mère sait")
		check(page_text().contains("Il me l’a dit") == (i in [0,5]),"Le mensonge expliqué")
		check(page_text().contains("dans vos poches") == (i in [1,2,3]),"La mère ignore")
		await play("prime carte_quatre")
		check(story.vars.avis_loups==1,"Avis présent")
		var journal := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i2_carte_quatre"))
		check(journal.contains("Douze couronnes pour deux loups") and journal.contains("Elle le cache") == (i in [0,5]),"Carnet après la relève")
	base = starts.i2_carte_quatre
	var receipts := ["huile double_paie/0/0 sergent carte_quatre","huile double_paie/20/1 familles carte_quatre","huile prix_ferme/1 lampiste double_paie silence_huile carte_quatre","huile autre_client carte_quatre","huile prix_ferme/1 double_paie/0/0 familles carte_quatre","huile lampiste double_paie sergent carte_quatre"]
	var wolves := ["enclos empreinte pistage/20 ronde","enclos empreinte vacarme/20","enclos empreinte roc_nu/1 glissade/1 ruisseau mousse ronde","enclos abandon_loups","enclos empreinte glissade/1 roc_nu/1 abandon_loups","enclos empreinte ruisseau mousse ronde"]
	for i in receipts.size():
		reset()
		story.vars.couronnes = 6 if i!=2 else 0
		story.vars.bottes_vues = i%2
		var paths := [receipts[i],wolves[i]+" retour_loups carte_quatre"]
		if i%2: paths.reverse()
		for j in 2:
			await play(paths[j])
			check(layout._atlas.actions.size()==2-j,"Retrait sur la carte")
			story.session._save()
			check(story.session._load_save() and layout._atlas.actions.size()==2-j,"Reprise du jour 4")
		var notes := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i2_carte_quatre"))
		check(notes.contains("branche entre deux pierres") == (i==0),"Repère après pistage et reprise")
		check(notes.contains("Le bon 47") == (i!=3) and notes.contains("sentier des bergers"),"Notes des préparatifs")
		check(story.vars.couronnes==[0,6,4,6,0,6][i],"Prix et silence")
		check(story.vars.get("sort_recu")==["garde","familles","silence","refus","familles","garde"][i],"Reçu")
		check(story.vars.get("sort_loups")==["ronde","ecartes","ronde","abandon","abandon","ronde"][i],"Meute")
		await play("hauteurs carte_quatre hauteurs grilles")
	reset()
	story.vars.couronnes = 6
	await play("huile double_paie/0/0 silence_huile carte_quatre")
	check(story.vars.couronnes == 4,"Reçu payé puis silence")
	for route in ["roc_nu/1 glissade/1","glissade/1 roc_nu/1"]:
		reset()
		await play("enclos empreinte "+route)
		check(story.vars.get("piste_ratee",0)==1 and story.vars.get("ressaut_rate",0)==1,"Deux jets épuisés")
		for option in story._current_choices:
			check(not option.has("roll"),"Aucun jet à répéter")
		await play("ruisseau mousse ronde retour_loups carte_quatre")
	for action in ["victoire","défaite","fuite"]:
		reset()
		var cash: int = story.vars.couronnes
		await play("enclos empreinte meute")
		var arena = game._combat_panel.hunter
		var duel = arena.duel
		check(duel.count_alive()==2 and duel.talks().is_empty(),"Meute sans dialogue")
		if action == "fuite":
			duel.resolve("Fuite",20)
			arena.leave(duel.destination)
		else:
			if action == "victoire": duel.foe.pv = 0
			else: story.vars.pv = 0
			arena.end_duel()
			story.select_choice(0)
		await play("retour_loups")
		check(story.vars.couronnes==cash+(12 if action=="victoire" else 0),"Prime conditionnelle")
		check(story.vars.pv>0,"Survie au col")
		await play("soins_quatre carte_quatre")
		check(story.vars.pv==story.vars.pv_max and story.vars.soins_ysilde_j4==1,"Soins du jour 4")
		check(not layout._atlas.actions.has("i2_enclos"),"Pas de deuxième chasse")

func persuade_manor(expected: String) -> void:
	var arena = game._combat_panel.hunter
	var duel = arena.duel
	check(duel.available("Dialogue"),"Parole disponible")
	var miss = duel.resolve("Persuader",1)
	check(miss.replies == 1 and not duel.available("Persuader"),"Échec sans deuxième tentative")
	duel.reset()
	duel.resolve("Persuader",20)
	check(duel.destination == expected,"Destination de persuasion")
	arena.leave(duel.destination)
	await get_tree().process_frame
	await get_tree().process_frame
	check(layout._spread.continuation.is_empty(),"Dialogue sur une double page")

func manor() -> void:
	var checks := {
		"i2_plateau":["agilite","Instinct"], "i2_rayons":["agilite","Instinct"],
		"i2_empreinte":["perception","Instinct"], "i2_glissade":["perception","Instinct"],
		"i2_registre":["intelligence","Esprit analytique"], "i2_huile":["eloquence","Marchandage"],
		"i2_hommes":["intelligence","Esprit analytique"]
	}
	for id in checks:
		var found := false
		for option in StoryLoader.get_scene(id).choices:
			var roll: Dictionary = option.get("roll",{})
			if roll.get("stat") == checks[id][0]:
				found = roll.get("bonuses",{}).get(checks[id][1]) == 2
		check(found,"Bonus de talent "+id)
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i2_grilles
	for direct in [true,false]:
		reset()
		await play("livraison rayons surpris/1 " + ("garde_veyr" if direct else "sommation/1 garde_veyr"))
		await persuade_manor("i2_expulsion")
		check(page_text().contains("tablier")==direct and not story.vars.get("registre",0),"Épouse et expulsion")
		await play("doyen")
	for outcome in ["liste","defaite","accord","sans_livre","silence"]:
		reset()
		story.vars.ordre_detention = 1
		story.vars.talent = "Esprit analytique"
		story.vars.intelligence = 7
		story.vars.accessoire = "Nécessaire d’investigation"
		await play("livraison rayons " + ("surpris/1 sortie_vide/20" if outcome=="sans_livre" else "vol_veyr/20") + " doyen ordre_ecrit hommes")
		if outcome == "liste":
			await play("liste_doyen/4 retour_veyr")
		else:
			if outcome != "silence":
				await play("page_reclamee/3")
				check(not page_text().contains("\\n"),"Retours à la ligne du dialogue")
			await play("patrouille")
			if outcome=="accord":
				await persuade_manor("i2_marcheurs")
			else:
				await resolve_manor("défaite",2)
			await play("retour_veyr")
		var seized: bool = outcome in ["defaite","sans_livre"]
		check(bool(story.vars.get("copie_signalee",0)) == (outcome!="silence"),"Révélation de la copie")
		check(bool(story.vars.get("ordre_detention",0)) != seized and bool(story.vars.get("copie_saisie",0)) == seized,"Sort de la copie")
		check(bool(story.vars.get("registre",0)) == (outcome!="sans_livre"),"Sort du registre")
		story.session._save()
		reset()
		check(story.session._load_save() and bool(story.vars.get("ordre_detention",0)) != seized,"Reprise de la preuve")
		story._play_scene("i3_ordre")
		await get_tree().process_frame
		await get_tree().process_frame
		check(page_text().contains("la page que ses hommes") == seized,"Saisie connue de Marrek")
		check(page_text().contains("copié un ordre") == (outcome in ["liste","accord"]),"Copie recherchée")
		check(layout._spread.continuation.is_empty(),"Ordre sur une double page")
	for via in ["confiance","preuve","negociation","persuasion","intimidation","sans"]:
		reset()
		story.vars.grille_ouverte = int(via=="preuve")
		story.vars.mortemer_informe = int(via!="confiance")
		story.vars.ordre_detention = int(via=="preuve")
		story.vars.rencontre_garcon = int(via=="sans")
		story.vars.sort_recu = "familles"
		var money: int = story.vars.couronnes
		await play("salon tiroir gardienne lettres recherches urne_veyr discretion")
		match via:
			"confiance": await play("confiance_veyr brouillon comptes offres livre_veyr doyen")
			"preuve": await play("temoignage brouillon comptes offres livre_veyr doyen")
			"sans": await play("temoignage brouillon comptes offres sans_livre offres sans_livre doyen")
			"negociation": await play("comptes offres insister_veyr refus_veyr/1/0 offres insister_veyr refus_veyr/1/0 offres marche_veyr offres marche_veyr livre_veyr doyen")
			"persuasion": await play("comptes offres insister_veyr livre_veyr/20/0 doyen")
			"intimidation": await play("comptes offres insister_veyr livre_veyr/20/1 doyen")
		check(story.vars.get("voie_registre","sans")==via and bool(story.vars.get("registre",0))==(via!="sans"),"Registre "+via)
		check(story.vars.couronnes==money and bool(story.vars.get("solde_abandonne",0))==(via=="negociation"),"Solde du contrat")
		check(not story.vars.get("boite_musique",0),"Boîte facultative")
		await play("lanternes accusation manchettes hommes" if via in ["confiance","preuve","sans"] else "lanternes ordre_ecrit hommes")
		await play("mefiance/1 dessous_table retour_veyr")
		check(not story.vars.get("avance_mortemer",0) and story.vars.patrouille=="payee","Patrouille payée")
		check(story.vars.couronnes==money-8,"Paiement unique")
		story.vars.promesse_ysilde = 0
		await play("mur_soir dette bilan_veyr")
		if via!="sans":
			await play("recette flacon laisser_fiole parole_soir/0/1")
			check(story.vars.get("fiole_refusee")==1,"Refus confirmé")
		else:
			await play("parole_soir")
		await play("six_noms ligne_vide")
		check(not story.vars.get("fiole_ysilde",0) and not story.vars.get("destination_confirmee",0),"Aucune confidence")
	reset()
	story.vars.ordre_detention = 1
	await play("salon tiroir gardienne lettres boite recherches peur urne_veyr discretion confiance_veyr brouillon comptes offres")
	check(story._current_choices.size()==5,"Confiance et preuve accessibles ensemble")
	await play("insister_veyr offres livre_veyr/0/1 doyen")
	check(story.vars.get("voie_registre")=="preuve","Choix de la preuve malgré la confiance")
	reset()
	story.vars.ordre_detention = 1
	await play("salon tiroir gardienne lettres recherches urne_veyr discretion comptes offres deux_ordres livre_veyr doyen accusation hommes avance_doyen retour_veyr")
	check(story.vars.get("seconde_fraude")==1 and story.vars.get("voie_registre")=="preuve","Preuve présentée tardivement")
	reset()
	story.vars.promesse_ysilde = 1
	story.vars.rencontre_garcon = 0
	await play("livraison rayons vol_veyr/20 doyen")
	var journal = preload("res://scripts/modules/karn_journal.gd")
	check(not str(journal.entries(story.vars,"i2_doyen")).contains("quarante-deux noms"),"Pas de total avant lecture")
	await play("ordre_ecrit hommes voitures_sud/20 retour_veyr mur_soir bilan_veyr recette flacon parole_soir dernier_mot six_noms ligne_vide")
	check(str(journal.entries(story.vars,"i2_ligne_vide")).contains("quarante-deux noms"),"Relevé de Karn")
	story.session._save()
	reset()
	check(story.session._load_save() and story.get_current_scene_id()=="i2_ligne_vide","Reprise au refuge")
	check(story.vars.get("voie_registre")=="vol" and not story.vars.get("entretien_veyr",0) and story.vars.get("fiole_ysilde")==1 and story.vars.get("destination_confirmee")==1,"Vol sans entretien et promesse")
	reset()
	await play("livraison rayons vol_veyr/20 doyen ordre_ecrit hommes patrouille")
	await resolve_manor("défaite",2)
	await get_tree().process_frame
	check(page_text().contains("Même le registre") and story.vars.get("registre")==1,"Registre conservé après la défaite")
	await play("retour_veyr")
	for escape in ["sortie_vide/20 doyen","sommation/1 salon","salon"]:
		reset()
		await play("livraison rayons surpris/1 "+escape)
	for action in ["victoire","défaite","fuite"]:
		reset()
		story.vars.couronnes = 0
		story.vars.soins_ysilde_j4 = 1
		await play("livraison rayons surpris/1 garde_veyr")
		await resolve_manor(action,1)
		check((story.get_current_scene_id()=="i2_garde_desarme")== (action=="victoire"),"Désarmement du garde")
		if action=="défaite":
			await play("salon tiroir gardienne lettres boite recherches peur urne_veyr discretion comptes offres sans_livre doyen")
			check(story.vars.get("boite_musique")==1,"Écoute après capture")
		else:
			await play("doyen")
		await play("ordre_ecrit hommes")
		check(story._current_choices.size()==3,"Pas de paiement à crédit")
		if action=="défaite":
			check(story.vars.pv*4 <= story.vars.pv_max,"Après la capture, la défaite serait mortelle")
			story.vars.potions = 1
			story.session._show_sheet()
			story.session.sheet.drink()
			story.session.sheet.close()
			check(story.vars.pv*4 > story.vars.pv_max,"Soin avant la patrouille")
		await play("patrouille")
		await resolve_manor(action,2)
		if action=="défaite":
			await get_tree().process_frame
			check(not page_text().contains("Même le registre"),"Aucun registre après la capture sans accord")
		var hp: int = story.vars.pv
		await play("retour_veyr mur_soir")
		check(hp>0 and story.vars.pv==hp and not story.vars.get("registre",0),"Pas de deuxième soin")
		check(bool(story.vars.get("avance_mortemer",0)) == (action!="victoire"),"Avance de la patrouille après "+action)
		story._play_scene("i3_cour")
		var reply: String = layout._current_page.get_bound_arguments()[0]
		check(reply.contains("perdu assez de temps")== (action=="victoire") and reply.contains("depuis hier soir")== (action!="victoire"),"Voix derrière les portes")

func resolve_manor(action: String, count: int) -> void:
	var arena = game._combat_panel.hunter
	var duel = arena.duel
	check(duel.count_alive()==count,"Effectif")
	if action=="fuite":
		duel.resolve("Fuite",20)
		arena.leave(duel.destination)
	else:
		if action=="victoire": duel.foe.pv = 0
		else: story.vars.pv = 0
		arena.end_duel()
		story.select_choice(0)
	await get_tree().process_frame

func check_marrek(scene: String) -> void:
	var notes := preload("res://scripts/modules/karn_journal.gd").entries(story.vars,scene)
	var text := str(notes)
	check(text.contains("A donné l’ordre de m’arrêter."),"Ordre conservé "+scene)
	check(text.contains("Sans oignons.") == (scene=="i3_ravin"),"Ajout au ravin "+scene)
	var results := ["A refusé devant témoins","M’a laissé une demi-heure","A envoyé ses hommes","A soulevé le loquet","On s’est battus."]
	var visible := results.filter(func(line): return text.contains(line))
	check(visible.size()==int(scene in ["i3_ravin","i3_treve","i3_passage_force"]),"Issue de Marrek "+scene)
	if scene=="i3_ravin":
		var index: int = 3 if story.vars.get("passage_ecuries",0) else {"refus":0,"delai":1,"retrait":2,"combat":4}.get(story.vars.issue_marrek,-1)
		check(visible==[results[index]],"Issue au ravin "+str(story.vars.issue_marrek))

func marrek() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i3_tresse
	for road in ["route","foret"]:
		for route in ["preuve","colin","confidence","parole","capture","victoire","reddition","depot","depot_echec"]:
			reset()
			story.vars.merge({"chemin_karn":road,"aide_colin":int(route=="colin"),"confidence_marrek":int(route=="confidence"),
				"ordre_detention":int(route=="preuve"),"copie_saisie":int(route=="capture"),"copie_signalee":int(route in ["preuve","capture"]),
				"perception":7 if route=="victoire" else 5,"agilite":5,"registre":1,"fiole_ysilde":1,"boite_musique":1},true)
			await play("ordre")
			check(story._current_choices.size()==(3 if route=="preuve" else 2),"Preuve disponible uniquement si conservée")
			var outcome := "combat"
			match route:
				"preuve":
					await play("refus_public ravin")
					outcome = "refus"
				"colin","confidence":
					await play("delai")
					check(page_text().contains("rapport hier") == (route=="colin"),"Rapport du gué signé la veille")
					await play("ravin")
					check(page_text().contains("oignons"),"Colin au ravin")
					outcome = "delai"
				"parole":
					await play("retrait/20 ravin")
					outcome = "retrait"
				_:
					var failed: bool = route in ["capture","depot_echec"]
					await play("arrestation/1/0" if failed else "arrestation/0/1")
					check(page_text().contains("trier mes ordres")==failed,"Refus uniquement après échec")
					check(page_text().contains("Il se tourne vers ses hommes")==failed,"Geste de Marrek uniquement après échec")
					if route.begins_with("depot"):
						var before: int = story.vars.pv
						await play("ecuries")
						check(story.vars.pv==before and page_text().contains("mordre") and not page_text().contains("connaissance"),"Arrestation volontaire sans blessure")
						check(page_text().contains("souche") == (road=="foret"),"Remise de l’épée au bon endroit")
						await play("ravin")
						outcome = "arrestation"
					else:
						await play("garde_"+road)
						var arena = game._combat_panel.hunter
						var duel = arena.duel
						check(duel.opening == (road=="foret" and route!="victoire"),"Initiative de la garde")
						if route=="reddition":
							duel.foe.pv = 6
							duel.resolve("Reddition",20)
							arena.leave(duel.destination)
						else:
							if route=="victoire": duel.foe.pv = 0
							else: story.vars.pv = 0
							arena.end_duel()
							story.select_choice(0)
						await get_tree().process_frame
						await get_tree().process_frame
						check(layout._spread.continuation.is_empty(),"Sortie du combat")
						check_marrek(story.get_current_scene_id())
						if route=="capture":
							check(story.vars.pv==5 and page_text().contains("loquet"),"Évasion par les écuries")
						await play("ravin")
			check(story.vars.get("issue_marrek")==outcome and story.vars.registre and story.vars.boite_musique and story.vars.fiole_ysilde,"Issue et effets conservés")
			check(bool(story.vars.get("passage_ecuries",0)) == (route in ["capture","depot","depot_echec"]),"Retard au ravin uniquement après passage par les écuries")
			check(story.vars.noms_copies==7,"Sept noms au ravin")

func karn() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i3_ravin
	for i in 3:
		reset()
		var money := 0 if i == 1 else 12
		story.vars.merge({"couronnes":money,"registre":int(i==0)},true)
		await play("breche rue")
		check(page_text().ends_with("un dernier clou.") and not layout._spread._plate.visible,"Affichage de l’ordonnance")
		await play("pain")
		var street: Rect2 = layout._spread._plate.get_rect()
		check(layout._spread._plate.visible and street.size.x == 562, "Rue de Karn avant le choix")
		var journal = preload("res://scripts/modules/karn_journal.gd")
		check(not str(journal.entries(story.vars,"i3_pain")).contains("ordonnance de Karn"),"Carnet sans révélation anticipée")
		check(story._current_choices.size()==1 and story._current_choices[0].text.begins_with("Acheter" if money else "Accepter"),"Geste à l’étal")
		await play("paves")
		check(layout._spread._plate.visible and layout._spread._plate.get_rect() == street, "Même cadrage après le choix")
		check(not str(journal.entries(story.vars,"i3_paves")).contains("ordonnance de Karn"),"Aucun nom avant la copie")
		check(page_text().contains("pièce")==bool(money) and story.vars.couronnes==money,"Bourse intacte")
		await play("ordonnance")
		var decree := str(journal.entries(story.vars,"i3_ordonnance"))
		check(decree.contains("ordonnance de Karn") and not decree.contains("Vivant."),"Veyr avant Germain")
		check(page_text().contains("récupérez votre pièce")==bool(money),"Ramasser la pièce seulement après l’achat")
		await play("empreintes")
		check(page_text().contains("carreaux bleus") and page_text().contains("Votre femme a vos lunettes"),"Promesse à Germain")
		check(page_text().strip_edges().ends_with("Vivant."),"Dernier mot de la rencontre")
		check(page_text().contains("confiscations") == (i==0),"Comparaison avec le registre")
		await play("cordon cour/0/"+str(i))
		check(story.vars.get("pensee_cordon")==["mains","maladie","enfant"][i],"Pensée au rempart")
		var notes := str(journal.entries(story.vars,"i3_cour"))
		check(not notes.contains("Germain, charpentier") and notes.contains("Vivant. Les carreaux bleus"),"Germain vivant dans sa fiche")
		check(notes.contains("ordonnance de Karn") and notes.contains("toute la rue")== (i==0),"Signatures au carnet")
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i3_cour
	for i in 12:
		reset()
		var origin: String = ["aide","escorte","question","passe"][i%4]
		var bird := i%4 < 2
		var flask := i<8
		var offered := i<4
		var shown := bird and (i<4 or i>=8)
		story.vars.colin_blesse = i%2
		story.vars.aide_colin = 1-i%2
		story.vars.merge({"anselme":origin,"medaillon":int(bird),"fiole_ysilde":int(flask),"fiole_refusee":int(not flask),"couronnes":0},true)
		await play("medecin")
		check(story._current_choices.size()==1+int(flask),"Proposition de la fiole")
		await play("convoi/0/"+str(int(flask and not offered)))
		check(page_text().contains("au sec")==offered and story._current_choices.size()==1+int(bird),"Refus de la fiole et médaillon facultatif")
		if shown:
			await play("oiseau")
			check(page_text().contains("La boue") == (origin=="aide") and page_text().contains("ma porte")== (origin=="escorte"),"Souvenir du prologue")
		await play("releve")
		check(page_text().contains("tresse de laine jaune"),"Colin retrouvé")
		check(page_text().contains("bandage sale")==bool(i%2),"Blessure de Colin au gué")
		check(page_text().contains("gravillon") and not page_text().contains("Colin !"),"Ne pas alerter la patrouille")
		await play("pommes")
		if i%3!=0:
			await play("etal "+("pepins" if i%2 else "cliente")+" mains")
			check(page_text().contains("trop petites") and not page_text().contains("Mathilde"),"Lucidité à l’étal")
			if i%3==2:
				await play("bache")
		await play("escalier")
		story.session._save()
		story.vars.clear()
		check(story.session._load_save() and story.get_current_scene_id()=="i3_escalier","Reprise aux catacombes")
		check(bool(story.vars.medaillon)==bird and bool(story.vars.fiole_ysilde)==flask and story.vars.couronnes==0,"Objets conservés")
		check(bool(story.vars.get("medaillon_montre_karn",0))==shown and bool(story.vars.fiole_presentee)==offered,"Souvenir et fiole indépendants")
		var book := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i3_escalier"))
		check(book.contains("reconnu en voyant l’oiseau")==shown and book.contains("refusé la fiole")==offered,"Anselme au carnet")
		check(book.contains("Toujours sa tresse au poignet") and book.contains("Prévenir Marrek."),"Colin au carnet")
		check(book.contains("Les pommes rouges")== (i%3!=0) and book.contains("couvert l’étal")== (i%3==2),"Trace facultative de l’étal")

func eleonore() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i3_escalier
	for i in 12:
		var state: Dictionary = base.duplicate(true)
		var paid := i % 3 == 0 or i < 6
		var offered := i%3==2 and i%2==1
		var stolen := i in [1,2]
		var heard := i==4
		var box := i%4 in [0,2] and not stolen
		var bag := i%4 in [0,1] or i==2
		var before := int(state.vars.couronnes)
		state.vars.merge({"pommes_visite":i%2,"destination_confirmee":i%2,"promesse_ysilde":i%2,"question_portrait":int(i%4<2),
			"voie_registre":"vol" if stolen else ("confiance" if paid else "negociation"),
			"fiole_presentee":int(offered),"garcon_entendu":int(heard),
			"boite_musique":int(box),"sacoche_perrine":int(bag),
			"registre":int(i%3!=0),"fiole_ysilde":int(i%3==2),"fiole_refusee":int(i%3==1),
			"solde_abandonne":int(not paid),"issue_marrek":"refus" if i%2 else "delai",
			"choix_garcon":["","promesse","libre","voyage"][i%4]},true)
		story.restore(state)
		check(page_text().contains("Plus rien")== (not paid),"Accord au manoir")
		check(not layout._spread._plate.visible,"Éléonore reste dans le noir")
		await play("sept")
		check(layout._spread._plate.visible and page_text().contains("La lampe se rallume"), "Premier portrait à la lampe")
		check(page_text().contains("dernier mot")==bool(i%2),"Message d’Ysilde")
		var journal = preload("res://scripts/modules/karn_journal.gd")
		check(not str(journal.entries(story.vars,"i3_sept")).contains("Sept noms"),"Décompte encore inconnu")
		await play("chaise")
		check(str(journal.entries(story.vars,"i3_chaise")).contains("Sept noms"),"Décompte après la question")
		check(page_text().contains("gardé votre chaise"),"Invitation d’Ysilde")
		check(page_text().contains("dent de travers") == (i%4<2),"Détail confié par Gaspard")
		await play("noms")
		check(page_text().contains("le soir même")==bool(i%4),"Rencontre en cellule")
		check(page_text().contains("fait sortir")==(i%4==2),"Évasion racontée")
		check(page_text().contains("derrière la porte")==heard,"Seulement entendu")
		await play("vivant/0/%d vergers" % (i%3))
		check(page_text().contains("vraie pomme")==bool(i%2),"Détour à l’étal")
		await play("vers signature")
		check(page_text().contains("toute la rue")==bool(i%3),"Héritage établi par le registre")
		check(page_text().contains("la fiole")==(i%3==2),"Fiole présente")
		check(page_text().contains("Anselme")==offered,"Refus du médecin")
		check(page_text().contains("portes avant le remède")==offered,"Ordre du rite")
		check(page_text().contains("Le livre, j’ai eu du mal")== (i%3==2),"Le livre et la fiole")
		await play("clocher")
		if i<3:
			await play("sa_place")
		await play("rentrer")
		check(page_text().contains("poignet")==(i%3==2),"Motif du retour")
		await play("jardins")
		check(page_text().contains("Dix-huit") and not story.vars.get("nuit_18",0),"Sonnerie sans nuit dans les ruines")
		check(not page_text().contains("Je rentre avec frère Aldren"),"Aucun adieu au garçon le jour 5")
		await play("solde")
		check(page_text().contains("manquait un")==stolen,"Livre volé")
		check(page_text().contains("boîte à musique")==box and page_text().contains("sacoche de Perrine")==bag,"Objets confiés à Éléonore")
		check(not story.vars.boite_musique and not story.vars.sacoche_perrine,"Objets quittent le sac")
		check(page_text().contains("laissez la fiole")==(i%3==2),"Fiole visible sur le bureau")
		check(not story.vars.registre and not story.vars.fiole_ysilde,"Inventaire au départ")
		check(bool(story.vars.get("registre_remis",0))==bool(i%3) and bool(story.vars.get("fiole_remise",0))==(i%3==2),"Dépôt au bureau")
		check(story.vars.couronnes==before+(150 if paid else 0),"Solde du contrat")
		story.session._save()
		check(story.session._load_save() and story.vars.couronnes==before+(150 if paid else 0),"Reprise après règlement")
		await play("message_colin")
		check(page_text().contains("quand elle rentrera")==bool(i%2),"Marrek ignore le retour")
		check(page_text().contains("je m’en occupe")== (heard or i%4 in [1,3]),"Détention connue")
		check(page_text().contains("Je vais être en retard")==bool(i%2) and page_text().contains("main propre")== (i%2==0),"Colin signalé au capitaine")
		var notes := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i3_message_colin"))
		check(not notes.contains("Prévenir Marrek") and not notes.contains("J’en emporte"),"Carnet après départ")
		var handoff := ("Sa tournée était prête. " if story.vars.get("courrier_examine",0) else "") + "Éléonore a promis de rendre sa sacoche à Perrine."
		check(notes.contains(handoff)==bag and notes.contains("confié la boîte à Éléonore")==box,"Dépôt après reprise")
		check(not story.vars.get("souvenir_perrine",0) and not story.vars.get("souvenir_constance",0),"Aucun souvenir anticipé")
		await play("depart_veyr")
		check(page_text().contains("Sa chaise") and page_text().contains("fiole dans sa poche")== (i%3==1),"Visite chez Ysilde")
		check(page_text().contains("insigne")==bool(i%2),"Refus public de Marrek")
		check(page_text().contains("soupe")==(i%4==1),"Promesse au prisonnier")
		await play("boiserie")
		check(page_text().contains("un trait") and not page_text().contains("Lise"),"Une encoche sans la lettre de Lise")
		story.select_choice(0)
		check(story.get_current_scene_id()=="i3_mercenaire","Fin du contrat")
		story.session.return_to_choice()
		check(story.get_current_scene_id()=="i3_rentrer" and story.vars.couronnes==before,"Retour avant paiement")
		check(bool(story.vars.boite_musique)==box and bool(story.vars.sacoche_perrine)==bag,"Objets restitués avant décision")
		check(bool(story.vars.registre)==bool(i%3) and bool(story.vars.fiole_ysilde)==(i%3==2) and not story.vars.has("contrat_rempli"),"Inventaire restauré")
		await play("remonter")
		if i >= 6:
			continue
		var satchel := i%3
		story.vars.sacoche_perrine = int(satchel != 2)
		story.vars.courrier_examine = int(i < 3)
		var before_rest := 5 if i<4 else int(story.vars.pv_max)-1
		story.vars.pv = before_rest
		await play("perrine courrier")
		check(story._current_choices.size()==(1 if satchel==2 else 2),"Sacoche disponible")
		await play("reponse/0/%d" % (satchel%2))
		check(page_text().contains("bière")== (satchel==0),"La chope rappelle la promesse")
		check(page_text().contains("Le chien")== (i==0),"Les Roux après lecture et restitution")
		check(page_text().contains("rabat le cuir")== (i==0),"Silence de Perrine")
		check(bool(story.vars.sacoche_perrine)==(satchel==1) and bool(story.vars.get("souvenir_perrine",0))==(satchel==0),"Trois sorts de la sacoche")
		story.session._save()
		check(story.session._load_save() and story.get_current_scene_id()=="i3_reponse","Reprise devant Perrine")
		await play("abri dix_huit")
		check(not page_text().contains("Lise") and story.vars.lettre_perrine==1,"Anonymat au dernier appel")
		check(page_text().contains("petit pied nu") and page_text().contains("vous le cache"),"La fenêtre et le clocher")
		check(page_text().ends_with("Puis une autre."),"La ville reste immobile")
		await play("reprise")
		check(page_text().contains("Perrine frappe") and not story.vars.get("nuit_18",0),"La rue reprend vie avant la note")
		await play("ligne")
		check(not story._current_choices[0].has("hint"),"Promesse sans annonce des soins")
		story.select_choice(0)
		check(story.get_current_scene_id()=="i3_palier" and story.vars.nuit_18==1,"Chapitre III terminé")
		check(story._progress.hint.contains("50"),"Annonce des soins au palier")
		story.session._save()
		check(story.session._load_save() and story._progress.remaining==2,"Reprise avant attribution")
		check(story.vars.pv==before_rest,"Pas de soin avant la nuit")
		story._progress.adjust(i%2,1)
		story._progress.adjust(3,1)
		story._progress.submit()
		var maximum := int(story.vars.pv_max)
		var restored := mini(maximum,before_rest+roundi(maximum*0.5))
		check(story.get_current_scene_id()=="i3_matin_karn" and story.vars.jour==6 and story.vars.pv==restored,"Repos après le palier, plafonné aux PV maximum")
		var diary := str(preload("res://scripts/modules/karn_journal.gd").entries(story.vars,"i3_matin_karn"))
		var tour := "Sa tournée était prête. " if i<3 else ""
		var returned := tour + "Je lui ai rendu sa sacoche. Elle a tout de suite vu la marque de la chope."
		var kept := tour + "J’ai vu Perrine à Karn. J’ai gardé sa sacoche."
		check(diary.contains("Dix-huitième appel") and diary.contains(returned)== (satchel==0) and diary.contains(kept)== (satchel==1),"Carnet du lendemain")
		story.session._save()
		check(story.session._load_save() and story.vars.palier==3 and not story._progress,"Reprise après attribution")
		check(story.vars.pv==restored,"Pas de deuxième soin à la reprise")
		story.restore({"scene":"i3_palier","vars":story.vars.duplicate(true),"flags":story.flags})
		check(story.get_current_scene_id()=="i3_matin_karn" and story.vars.pv==restored,"Palier déjà validé, aucun soin supplémentaire")

func sonneur() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i3_matin_karn
	for i in 12:
		reset()
		var remedy := i % 3 == 2
		var visit := i % 4 == 3
		var opening := i % 4 == 2 or i % 4 == 3
		var heard := i % 2 == 0
		var exchange := i % 3 == 1
		var battle := not remedy or i == 5
		var early := i < 4
		var before := int(story.vars.couronnes)
		story.vars.merge({"choix_garcon":["","promesse","libre","voyage"][i%4],"seconde_fraude":int(i==7),
			"registre":int(i%3!=0),"fiole_ysilde":int(remedy),"fiole_refusee":int(exchange),"solde_abandonne":int(exchange),
			"voie_registre":"negociation" if exchange else ("vol" if remedy else ""),"boite_musique":int(i%4!=0),
			"entretien_veyr":int(heard),"sacoche_perrine":int(i%2==1),"souvenir_perrine":int(i%2==0)},true)
		var attempt: String = ["0/3","20/0","1/0","20/1","1/1","20/0","20/2","1/2","20/0","20/1","0/3","20/1"][i]
		await play("i4_nef i4_appel i4_pilier i4_seuil/"+attempt)
		check(story._current_choices.size()==2+int(remedy),"Fiole requise pour répondre")
		var warning: Dictionary = story._current_choices[int(remedy)]
		check(warning.get("icon")=="skull" and not warning.text.contains("☠") and warning.hint.contains("mort"),"Risque annoncé")
		await play("retour seuil")
		if not early:
			if battle:
				await play("duel")
				if story.get_current_scene_id()!="i4_duel": return
				var arena = game._combat_panel.hunter
				check(not arena.duel.available("Fuite") and arena.duel.talks().is_empty(),"Pas de fuite ni de négociation")
				check(arena.duel.dodge_bonus==(2 if attempt=="20/0" else 0),"Bonus de lecture des bras")
				arena.duel.foe.pv = 0
				arena.end_duel()
				check(page_text().contains("tremblent encore"),"Note du Sonneur")
				story.select_choice(0)
				check(story.get_current_scene_id()=="i4_supplication","Dernière supplication")
			else:
				await play("secours")
				check(page_text().contains("Vous ne reculez pas.")==(attempt=="20/0"),"Observation avant l’apaisement")
			await play("poutres constance meche")
			check(story.vars.issue_sonneur==("vaincu" if battle else "apaise") and bool(story.vars.fiole_ysilde)==remedy,"Fiole intacte")
			check(page_text().contains("J’avais un an")!=heard,"Ce qu’on sait de la mèche")
			check(story._current_choices.size()==1+int(i%4!=0),"Pas de berceuse sans boîte")
			await play("berceuse voix" if opening else "voix")
			if attempt=="20/1":
				await play("attente")
			check(story.vars.meche_vue==1 and bool(story.vars.get("souvenir_constance",0))==opening,"La mèche et le souvenir sont distincts")
			if visit:
				await play("garcon")
				if i==7:
					await play("tirage")
					check(page_text().contains("tous les billets") and page_text().contains("Éléonore regarde Aldren"),"Preuve du deuxième tirage et réaction")
				await play("regard")
				check(story._current_choices[0].text.contains("Écoutez d’abord"),"Répondre au garçon")
			await play("bilan")
			check(page_text().contains("risque si on les appelle"),"Question du chasseur avant la réponse")
			check(page_text().contains("quarante-deux")==remedy and page_text().contains("retournée cette nuit"),"Inscription complétée dans la nuit")
			await play("risque")
			check(page_text().contains("genoux")== (remedy and not battle),"Réponse au Sonneur")
			check(page_text().contains("Anselme attend")==remedy and page_text().contains("que les appels s’arrêtent")!=remedy,"Les remèdes ou la relève")
			if remedy:
				await play("pari")
				check(page_text().contains("Qui peut prendre sa place"),"Question sur la relève")
				check(page_text().contains("demande Aldren")==visit,"Aldren ne parle que s’il est monté")
			await play("prix carnet choix argent rupture choix")
			check(story.vars.chaines_vues==1 and story._current_choices.size()==3+int(visit)+int(remedy),"Vision unique, options intactes")
		await play("retour i3_jardins")
		check(not page_text().contains("Dix-huit") and not page_text().contains("lampe") and page_text().contains("Germain traverse"),"Retour en plein jour")
		var together := visit and not early
		check(page_text().contains("Venez avec nous")==together,"Éléonore propose au garçon de partir avec eux au clocher")
		check(page_text().contains("les gardes iront chez ma mère")==together,"Il choisit de protéger sa mère")
		await play("solde")
		check(story.vars.couronnes==before+(0 if exchange else 150),"Solde du jour 6")
		check(page_text().contains("encore la mèche")!=early,"Gaspard et la mèche après la rencontre uniquement")
		check(page_text().contains("deuxième refrain")== (opening and not early),"La boîte au manoir")
		await play("message_colin depart_veyr")
		check(page_text().contains("escalier gardé")==(visit and early),"Obstacle avant le duel")
		check(page_text().contains("le garçon entre dans sa cellule")==together,"Retour avec Aldren après le clocher")
		if visit:
			check(page_text().find("Le soir de votre départ") >= 0 and page_text().find("Le soir de votre départ") < page_text().find("Le lendemain"),"Retour en cellule avant la visite chez Ysilde")
		await play("i4_lise")
		check(page_text().contains("souliers") and page_text().contains("Lise"),"Lettre de la sœur")
		story.session._save()
		check(story.session._load_save(),"Relire la lettre")
		await play("i3_boiserie")
		check(page_text().contains("le nom de Lise"),"Gravure à réception de la lettre")
		story.select_choice(0)
		check(story.get_current_scene_id()=="i4_mercenaire" and story.session.can_return(StoryLoader.get_scene("i4_mercenaire").end),"Reprise du jour 6")
		story.session.return_to_choice()
		check(story.get_current_scene_id()=="i4_retour" and story.vars.couronnes==before and bool(story.vars.fiole_ysilde)==remedy,"Retour avant paiement")
		await play("seuil" if early else "choix")

func finish_and_return(which: String) -> void:
	var checkpoint: Dictionary = story.session.checkpoint.duplicate(true)
	check(checkpoint.get("scene")=="i4_choix","Choix conservé jusqu’à la dernière page")
	story.session._save()
	story.session.checkpoint.clear()
	check(story.session._load_save(),"Reprise à la dernière page")
	story.select_choice(0)
	var id := "i4_fin_"+which
	var ending: Dictionary = StoryLoader.get_scene(id).end
	check(story.get_current_scene_id()==id and ending.complete_adventure and story.session.can_return(ending),"Fin complète et retour "+which)
	check(game._end_screen._title_label.text==ending.title,"Titre de fin")
	story.session.return_to_choice()
	check(story.get_current_scene_id()=="i4_choix" and story.session.ledger.visible,"Retour au clocher")
	for key in ["couronnes","registre","fiole_ysilde","lettre_perrine","sacoche_perrine","boite_musique","refus_garcon","chaines_vues","fin_karn","sort_aldren","avenir","contrat_rempli"]:
		check(story.vars.get(key)==checkpoint.vars.get(key),"Restitution "+key)

func finales() -> void:
	var first: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i4_choix
	for i in 12:
		var visit := i%4==3
		var memento := i%3==0
		var paid := i%2==0
		var held := i%3==1
		var thought: String = ["mains","maladie","enfant"][i%3]
		var home: String = ["route","tuiles","chambre"][i%3]
		base = first.duplicate(true)
		base.vars.merge({"choix_garcon":["","promesse","libre","voyage"][i%4],"garcon_entendu":int(i==4),
			"registre":1,"fiole_ysilde":1,"lettre_perrine":1,"solde_abandonne":int(not paid),
			"voie_registre":"vol" if paid else "negociation","medaillon_montre_karn":int(memento),
			"souvenir_constance":int(i%2==0),"boite_musique":1,"pensee_cordon":thought,
			"etal_couvert":int(not held),"sacoche_perrine":int(held),"souvenir_perrine":int(memento),
			"nom_cloue":int(memento),"sort_alliances":["acte","lettres","silence"][i%3],
			"issue_marrek":"refus" if memento else "combat","ordre_detention":int(memento),"copie_saisie":int(held)},true)
		reset()
		var cash := int(story.vars.couronnes)
		check(story._current_choices.size()==4+int(visit),"Voies disponibles au clocher")
		if visit:
			await play("demande choix")
			check(not story.vars.get("refus_garcon",0),"Se raviser ne vaut pas refus")
			await play("demande seul accord poignets transfert descente sentier")
			check(bool(story.vars.accord_garcon) and page_text().contains("Il pleuvait")==memento,"Accord et reconnaissance")
			check(page_text().contains("passage des fondateurs") and not page_text().contains("brèche"),"Aldren ressort avec les appelés, sans le nouveau gardien")
			check(not page_text().contains("passer devant lui"),"Le garçon reste au clocher")
			await play("retour_colin tresse retours tabouret manoir_fin")
			check(story._current_choices[0].text.contains("faite au garçon"),"Promesse faite au garçon")
			await play("adresse greffier fleurs courrier_mere factrice")
			check(page_text().contains("dernier tournant") and page_text().contains("copeau de plume"),"La dernière tournée de Perrine")
			check(story.vars.mere_prevenue and story.vars.couronnes==cash+150*int(paid),"Promesse à la mère et solde")
			finish_and_return("gardien")
			await play("argent rupture choix demande seul refus choix")
			check(story.vars.refus_garcon and page_text().contains("souffler") and story._current_choices.size()==4,"Refus après la vision")
			story.session._save()
			check(story.session._load_save() and story._current_choices.size()==4,"Refus conservé")
			await play("rupture")
		else:
			await play("argent rupture")
			check(page_text().contains("iront tous dans la tête"),"Substitution annoncée")
		await play("cuisine cassure")
		check(not story.session.ledger.visible and page_text().contains("cellule")== (i%4<2),"Silence selon le lieu du garçon")
		await play("dedans")
		check(page_text().contains("sous l’œil gauche"),"Reconnaître Constance malgré la substitution")
		check(not layout._spread._plate.visible and page_text().strip_edges().ends_with("encore là."),"Garder le panneau pour le voyageur")
		await play("panneau")
		check(page_text().strip_edges().ends_with("KARN."),"Dernier mot")
		finish_and_return("silence")
		await play("volontaire choix volontaire serment transfert marche lecture_carnet sentier")
		check(page_text().contains("passage des fondateurs")==visit and page_text().contains("brèche")!=visit,"Retour selon la présence d’Aldren")
		check(page_text().contains("passer devant lui")==visit,"Le garçon redescend avec Aldren")
		await play("retour_colin tresse retours tabouret manoir_fin libre fleurs visite")
		check(page_text().contains("il n’oublierait pas")== (i%4==1) and bool(story.vars.get("message_garcon",0))==(i%4==1),"Message seulement après promesse")
		check(story.vars.couronnes==cash and not story.vars.get("contrat_rempli",0),"Pas de paiement au clocher")
		await play("premiere_page")
		check(page_text().contains("manteau")==memento,"Anselme par Éléonore")
		finish_and_return("sonneur")
		await play("rite choix rite lecture treuil")
		check(page_text().contains("deux cloches sonnent"),"Les cloches sonnent encore au treuil")
		await play("chaine")
		check(page_text().contains(["sur votre lance","était malade","plus de quinze ans"][i%3]),"Une pensée devant la barre")
		check(story.vars.fiole_ysilde and not story.vars.registre and not story.session.ledger.visible,"Les noms, puis la barre")
		await play("maillon barre")
		check(layout._spread.winch.visible and layout._spread.winch.step==2 and page_text().strip_edges().ends_with("la chaîne."),"Attendre la poussée pour révéler le parvis")
		await play("portes")
		check(story.vars.fiole_ysilde and not story.vars.get("remede_livre",0),"La fiole reste au chasseur jusqu’au geste")
		await play("remede")
		check(page_text().contains("Je vous reconnais")==memento and story.vars.remede_livre and not story.vars.fiole_ysilde,"Le remède et le médaillon")
		await play("parvis")
		check(page_text().contains("corrigé quatre fois") and story.vars.lettre_perrine,"Le dernier courrier")
		await play("retour_colin tresse retours tabouret")
		check(page_text().contains("chope")==memento and page_text().contains("paume")== (not held),"Sacoche et pierre indépendantes")
		check(story.vars.lettre_livree and not story.vars.lettre_perrine,"Lettre remise même sans sacoche")
		await play("manoir_fin sortie_eglise")
		check(story.vars.couronnes==cash+150*int(paid) and not story.vars.sacoche_perrine,"Solde une seule fois")
		check(page_text().contains("Vous aviez promis")== (i%4==1),"Promesse tenue")
		check(page_text().contains("chez la voisine")== (i%4==2),"Seul le garçon évadé se cache chez la voisine")
		check(page_text().contains("couturière chez elle")==visit and page_text().contains("repas refroidir")==visit,"Après le voyage, le garçon accueille Aldren chez sa mère")
		await play("jugement dette/0/"+str(i%2)+" brouillon audience")
		check(page_text().contains("Marrek")==memento and page_text().contains("arrachée")==held,"Témoignages distincts")
		await play("temoins")
		check(page_text().contains("procès")== (i%2==0) and page_text().contains("Lise"),"Sort d’Aldren et lettre")
		await play("jardin")
		check(page_text().contains("Tobin") and not layout._spread._plate.visible,"Tobin apporte la pierre avant sa révélation")
		await play("pierre")
		check(page_text().contains("Constance Veyr, épouse aimée et mère dévouée."),"Retour de la pierre du cimetière")
		check(page_text().contains("Tu ne dormais")== (i%2==0),"Souvenir de la berceuse")
		await play("dispensaire metier "+home)
		check(story.vars.avenir==["route","karn","brumeval"][i%3],"Dernière décision libre")
		finish_and_return("verite")
	for inventory in [[0,0],[1,0],[0,1]]:
		base = first.duplicate(true)
		base.vars.merge({"registre":inventory[0],"fiole_ysilde":inventory[1],"choix_garcon":""},true)
		reset()
		check(story._current_choices.size()==3 and story._current_choices[0].next=="i4_volontaire","Aucun rite incomplet")
		await play("volontaire choix retour choix")

func ravin() -> void:
	base = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json")).i3_ravin
	var paths := {
		"gants/1 partage gravure/4 verification attelle":"sauve",
		"gants/1 partage parole_ravin/20 attelle":"sauve",
		"gants/1 partage liens delier attelle":"sauve",
		"gants/1":"ignore",
		"partage gravure/4 verification attelle":"sauve",
		"partage ressemblance/3 parole_ravin/20 attelle":"sauve",
		"partage ressemblance/1 refus_ravin/1 captif":"livre",
		"partage refus_ravin/1 liens delier attelle":"sauve",
		"partage liens captif":"livre",
		"partage liens delier attelle":"sauve",
		"partage chasseuse":"victoire",
		"partage refus_ravin/1 chasseuse":"defaite",
		"partage ressemblance/1 chasseuse":"fuite"
	}
	for late in [0,1]:
		reset()
		story.vars.merge({"passage_ecuries":late,"perception":7,"talent":"Instinct"},true)
		await play("avis")
		var observation: Dictionary = story._current_choices[0]
		check(observation.text==("Examiner l’avis." if late else "Observer ses mains."),"Indice caché avant le jet")
		var success := "signalement/9" if late else "doigts/6"
		await play(success+" partage index attelle breche")
		check(story.vars.sort_ravin=="sauve","Réussite au seuil avec Instinct")
		reset()
		story.vars.merge({"passage_ecuries":late,"perception":7,"talent":"Instinct"},true)
		await play("avis gants/8 breche" if late else "avis gants/5 breche")
		for path in paths:
			reset()
			story.vars.passage_ecuries = late
			story.vars.merge({"intelligence":7,"talent":"Esprit analytique","accessoire":"Nécessaire d’investigation"},true)
			var money: int = story.vars.couronnes
			await play("avis")
			check(story._current_choices.size()==3,"Une seule observation au ravin")
			await play(path)
			var outcome: String = paths[path]
			if path.ends_with("chasseuse"):
				if story.get_current_scene_id()!="i3_chasseuse": return
				var arena = game._combat_panel.hunter
				var duel = arena.duel
				if outcome=="fuite":
					duel.resolve("Fuite",20)
					arena.leave(duel.destination)
				else:
					if outcome=="victoire": duel.foe.pv = 0
					else: story.vars.pv = 0
					arena.end_duel()
					story.select_choice(0)
				await get_tree().process_frame
				await get_tree().process_frame
				check(layout._spread.continuation.is_empty(),"Sortie du duel du ravin")
				if outcome=="victoire":
					await play("attelle")
					outcome = "sauve"
				if outcome=="defaite": check(story.vars.pv==5,"Défaite non mortelle")
			await play("breche")
			check(story.vars.get("sort_ravin")==outcome and story.vars.couronnes==money,"Issue du ravin sans prime")
			if late and path=="partage liens captif":
				story.session._save()
				story.vars.clear()
				check(story.session._load_save() and story.vars.passage_ecuries and story.vars.sort_ravin=="livre","Reprise au rempart")
	reset()
	await play("breche")
	check(story.vars.sort_ravin=="ignore","Détour facultatif")
