extends Node

const SPEECH_TAGS := {
	"i1_arrivee":"Dehors, s’il vous plaît ! » lance une femme",
	"i1_sud":"Tu préfères rentrer chez ta mère ? » réplique son mari",
	"i1_lise":"je prends par où ? » demandez-vous",
	"i1_marrek":"Vous avez servi où ? » vous demande Marrek",
}

var visited := {}
var failures := 0
var checkpoints := {}

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(message)

func _ready() -> void:
	var prices := {"couronnes":40.0,"prix_fer":45.0,"part":0.5}
	check(EffectRunner.apply_templates("{couronnes} / {prix_fer} / {part}",prices) == "40 / 45 / 0.5" and prices.couronnes is float, "Montants affichés sans modifier la partie")
	var game = load("res://scenes/story/game_demo.tscn").instantiate()
	add_child(game)
	var story = game._narrative
	var layout = game._book._layout
	var spread = layout._spread
	layout._page_flip.enabled = DisplayServer.get_name() != "headless"
	story.session.preview = true
	story.session.file_path = "user://test_prologue_%d.json" % Time.get_ticks_usec()
	var build = load("res://scripts/modules/hunter_build.gd").new()
	for route in 16:
		if route:
			layout._page_flip.enabled = false
			story.restart()
		check(story._creator != null, "Création")
		story._creator.completed.emit(build.character("Aloïs"))
		var branch := route % 4
		var boar := route >> 2 # Galop, chute, victoire sans blessure, défaite.
		var read_contract := route < 8
		var search := route % 8 < 4
		var order: Array = [[],[0],[1],[2],[0,1],[0,2],[1,0],[1,2],[2,0],[2,1]][route % 10]
		var known := {}
		var stayed := false
		for step in 330:
			if layout._page_flip.turning:
				await layout._page_flip.flip_finished
			var id: String = story.get_current_scene_id()
			if "--checkpoints" in OS.get_cmdline_user_args():
				# Keep the first arrival. On the map prefer a run where Colin is still available.
				var key := id
				if id == "i1_relais" and story.vars.get("acces_tobin","") == "menace":
					key = "relais_menace"
				if id == "i2_retour" and story.vars.get("promesse_ysilde",0):
					key = "retour_promesse"
				if id == "i1_parvis" and story.vars.get("dates_tobin",0):
					key = "parvis_apres_tobin"
				if id == "i1_dates" and not story.vars.get("grille_ouverte",0):
					key = "dates_dehors"
				if id == "i1_carte" and story.vars.get("exercice_colin",0):
					key = "carte_apres_colin"
				if id == "i1_carte" and story.vars.get("vu_grille",0) and story.vars.get("entretien_aldren",0) and not story.vars.get("exercice_colin",0):
					key = "carte_souper"
				var open_questions: bool = id == "i1_corde" and not story.vars.get("lest_connu",0) and not story.vars.get("quatrieme_tombe",0)
				if not checkpoints.has(key) or open_questions:
					checkpoints[key] = {"scene":id,"vars":story.vars.duplicate(true),"flags":story.flags.duplicate(true)}
			if id in ["i4_fin_verite","fin_cinquante"]:
				break
			if id == "p_duel":
				var arena = game._combat_panel.hunter
				if game._combat_panel.presenting:
					game._combat_panel._entrance.kill()
					game._combat_panel._finish_intro()
				arena.effects.skip()
				check(boar != 0 and arena.duel.heavy and not arena.duel.opening and arena.tip.visible and arena.tip.text.contains("petite riposte"),"Charge annoncée")
				check(not arena.duel.available("Fuite") and not arena.duel.available("Dialogue"),"Face au sanglier")
				if boar == 1:
					arena.duel.resolve("Défense",0)
					arena.duel.resolve("Ennemi",15)
				if boar == 3:
					while story.vars.pv > 0: arena.duel.resolve("Ennemi",15)
				else:
					while arena.duel.foe.pv > 0: arena.duel.resolve("Attaque",15)
				arena.end_duel()
				arena.effects.skip()
				story.select_choice(0)
				check(story.get_current_scene_id()=="p_cloches","Issue du combat")
				continue
			if id == "i4_duel":
				var arena = game._combat_panel.hunter
				arena.duel.foe.pv = 0
				arena.end_duel()
				arena.effects.skip()
				story.select_choice(0)
				continue
			if id == "i2_carte_quatre":
				var fourth = layout._atlas
				check(fourth.visible and fourth.actions.size() == 3,"Trois destinations au jour 4")
				fourth.pins.i2_hauteurs.pressed.emit()
				fourth.go.pressed.emit()
				continue
			if id == "i2_carte":
				var atlas = layout._atlas
				check(atlas.visible and atlas.actions.has("i2_fin_visites"),"Carte du jour 3")
				atlas.pins.i2_fin_visites.pressed.emit()
				atlas.go.pressed.emit()
				continue
			if id == "i3_palier":
				check(story.vars.palier==2 and story.vars.nuit_18==1 and story.vars.jour==5,"Fin du chapitre III")
				var progress = story._progress
				progress.adjust(1,1)
				progress.adjust(4,1)
				progress.submit()
				continue
			if id == "i2_palier":
				var progress = story._progress
				check(story.vars.palier==1 and progress.remaining==2 and story.vars.nuit_17==1,"Fin du chapitre II")
				progress.adjust(4,1)
				progress.submit()
				check(story.vars.palier==1 and story.vars.jour==4,"Deux points obligatoires")
				if route==2:
					story.session._save()
					check(story.session._load_save(),"Reprise avant le jour 5")
					progress = story._progress
					check(progress.remaining==2,"Reprise avant attribution")
				progress.reset()
				progress.adjust(2,1)
				progress.adjust(4,1)
				check(progress.remaining==1 and progress.additions[4]==0,"Un seul point mental")
				progress.adjust(1,1)
				progress.submit()
				continue
			if id == "i1_palier":
				var progress = story._progress
				check(progress != null and progress.remaining == 2 and progress.accept.disabled, "Palier disponible")
				progress.adjust(0,1)
				progress.submit()
				check(story.vars.force == 5 and not story.vars.has("palier"), "Pas de validation partielle")
				if route == 0:
					story.session._save()
					check(story.session._load_save(), "Reprise du palier")
					progress = story._progress
					check(progress.remaining == 2,"Reprise avant validation")
				progress.reset()
				progress.adjust(1,1)
				progress.adjust(1,1)
				progress.adjust(1,1)
				check(progress.rows[1][3].disabled and progress.additions[1] == 1 and progress.rows[0][3].disabled, "Un seul point physique")
				if route%2:
					progress.adjust(1,-1)
					progress.adjust(0,1)
				progress.adjust(3,1)
				progress.accept.pressed.emit()
				check(story.vars.get("palier") == 1 and story.vars.pv_max == 35+3*(route%2), "PV et palier")
				continue
			if id == "i1_carte":
				if route == 9:
					story.session._save()
					story.vars.clear()
					check(story.session._load_save() and story.get_current_scene_id() == id,"Reprise sur la carte")
				var atlas = layout._atlas
				check(not spread.visible and atlas.visible, "Carte dépliée")
				check(atlas.pins.has("i1_relais") == not bool(story.vars.get("exercice_colin",0)), "Colin disponible")
				check(atlas.actions.has("i1_derniere") == (bool(story.vars.get("vu_grille",0)) and bool(story.vars.get("entretien_aldren",0))),"Ouverture du souper")
				for pin in atlas.pins:
					check((atlas.pins[pin].get_theme_stylebox("normal") is StyleBoxEmpty) == not atlas.actions.has(pin), "Cadre sur la carte : " + pin)
				var target := ""
				for key in (["i1_parvis","i1_grille"] if route%2 == 0 else ["i1_grille","i1_parvis"]):
					if atlas.actions.has(key):
						target = key
						break
				if target == "" and route in [7,8,11,12] and atlas.actions.has("i1_relais"):
					target = "i1_relais"
				if target == "":
					atlas.pins["post"].pressed.emit()
					check(not atlas.go.visible and atlas.selected == "post", "Note sans trajet jouable")
					if route == 0 and DisplayServer.get_name() != "headless":
						await get_tree().create_timer(0.8).timeout
						await RenderingServer.frame_post_draw
						var done := get_viewport().get_texture().get_image()
						done.resize(1200,675,Image.INTERPOLATE_LANCZOS)
						done.save_png("res://.godot/carte_notes.png")
					atlas.pins["i1_derniere"].pressed.emit()
					atlas.go.pressed.emit()
				else:
					atlas.pins[target].pressed.emit()
					check(atlas.go.visible and atlas.selected == target,"Itinéraire")
					if route in [0,7] and DisplayServer.get_name() != "headless":
						await get_tree().create_timer(0.8).timeout
						await RenderingServer.frame_post_draw
						var snap := get_viewport().get_texture().get_image()
						snap.resize(1200,675,Image.INTERPOLATE_LANCZOS)
						snap.save_png("res://.godot/carte_"+target+".png")
					atlas.go.pressed.emit()
					check(story.get_current_scene_id() == target, "Destination")
				continue
			var notes := preload("res://scripts/modules/karn_journal.gd").entries(story.vars,id)
			var journal := str(notes)
			var seen := {}
			var round_trip = JSON.parse_string(JSON.stringify(story.session._snapshot()))
			check(notes==preload("res://scripts/modules/karn_journal.gd").entries(round_trip.vars,round_trip.scene),"Notes après reprise "+id)
			for note in notes:
				check(not seen.has(note.title), "Note en double "+note.title+" "+id)
				seen[note.title] = true
				if note.section == 0:
					if note.id != "fils" and (note.id != "perrine" or id.begins_with("i1_")) and known.has(note.id):
						var prior: String = known[note.id]
						if note.id=="colin" and story.vars.get("message_colin",0):
							prior = prior.trim_suffix("Prévenir Marrek.")
						check(note.text.begins_with(prior),"Ligne disparue "+note.title+" "+id)
					known[note.id] = note.text
			check(known.size() == notes.filter(func(n): return n.section==0).size(),"Fiche disparue "+id)
			check(not seen.has("La place du marché"),"Ancienne note du marché")
			if seen.has("Colin"):
				check(known.colin.contains("Apprend")==bool(story.vars.get("exercice_colin",0)),"Entraînement de Colin")
				check(known.colin.contains("Cinq couronnes")==bool(story.vars.get("colin_paye",0)),"Paiement de Colin")
				check(known.colin.contains("menacé")== (story.vars.get("acces_tobin")=="menace"),"Menace à la grille")
			if seen.has("Éléonore Veyr"):
				check(known.eleonore.contains("dent")==bool(story.vars.get("question_portrait",0)),"Signalement d’Éléonore")
				check(known.gaspard.contains("conseil")==bool(story.vars.get("question_prime",0)),"Discrétion de Gaspard")
			if seen.has("Ysilde"):
				check(known.ysilde.contains("cuisine")== (story.vars.get("question_courrier",0)!=1),"Père de Perrine")
			var prose := story_text(spread)
			match id:
				"p_cloches":
					check(prose.contains(["déjà passé","quelques pas","quelques pas","ceinture"][boar]),"Issue du sanglier")
					check(story.vars.pv==[35,30,35,12][boar] and bool(story.vars.get("duel_sanglier",0))==(boar!=0),"Retour sur la route")
				"p_porte","p_seuil":
					check(prose.contains("Vous saignez.") == (boar in [1,3] and (branch==0 or id=="p_seuil")),"Anselme et la blessure")
				"i1_arrivee":
					check(prose.contains("plus commode")== (boar!=0) and prose.contains("bien se porter")== (boar==0),"Sanglier de Berthe")
				"p_route":
					check(notes.is_empty(), "Carnet avant le contrat")
				"i1_berthe":
					check(prose.contains("Quatorze nuits") and not journal.contains("Anselme"), "Première soirée")
				"i1_questions":
					check(prose.contains("dernière question") == (story.vars.get("questions_veyr",0) == 1), "Limite des questions")
				"i1_prime":
					check(prose.contains("Mortemer") == (story.vars.mortemer_informe == 1), "Discrétion")
				"i1_lettre":
					check(prose.count("préviendrez") == 1 and prose.count("deux doigts") == 1, "Une seule demande de Gaspard")
				"i1_nuit":
					check(journal.contains("Germain") and not journal.contains("Anselme"), "Noms de la première nuit")
				"i1_temoin":
					check(journal.contains("Anselme") and journal.contains("on l’appelait") == (branch == 2), "Note sur Anselme")
				"i1_chemise":
					check(prose.contains("deux semaines") and not journal.contains("Aldren"), "Durée de l’absence")
				"i1_convocation":
					check(prose.contains("prêtre") and prose.contains("frère Aldren") and prose.contains("remises à sonner"), "Convocation datée")
			if not visited.has(id) or id in ["p_cloches","p_porte","p_seuil","i1_arrivee"]:
				visited[id] = true
				await get_tree().process_frame
				await get_tree().process_frame
				check(spread._heading.visible == (id in ["p_route","p_titre"]),id + " titre")
				check(spread._chapter.visible == spread._heading.visible,id + " chapitre")
				check(spread._plate.visible == (id in ["p_route","p_chute","p_roue","p_choix","p_titre","i1_berthe","i1_mortemer","i1_gaspard","i1_perrine","i1_marche","i1_couturiere","i2_gue","i2_clou","i2_aubin","i2_lavoir","i2_releve_poste","i2_perron","i2_chemise_bleue","i2_grilles","i2_boite","i2_doyen","i2_recette","i1_lest","i1_forge","i2_matin_trois","i2_lit","i2_crue","i1_etriers","i3_pain","i3_paves","i3_etal","i3_sept","i3_dix_huit","i4_appel","i4_choix","i4_chaine","i4_maillon","i4_barre","i4_constance","i4_portes","i4_pierre","i4_tresse","i1_aldren","i2_lettres"]), id + " illustration")
				check((spread._arrow.visible or spread.winch.visible) == (story._in_continue_mode or spread.decision_pending or not spread.continuation.is_empty()), id + " flèche")
				check(not spread._body.scroll_active and not spread._left.scroll_active, id + " défilement")
				var overflow = spread._body.get_content_height() - spread._body.size.y
				var actions = spread._choices.size.y - spread._actions.size.y if spread._actions.visible else 0
				var left = spread._left.get_content_height() - spread._left.size.y
				check(overflow <= 1 and actions <= 1 and left <= 1, "Débordement %s %s %s %s" % [id, left, overflow, actions])
				if id == "p_pli":
					var document = spread._insert
					check(document.paper != null, "Papier du contrat")
					check(document.get_node("Signature").text == "Aloïs", "Signature")
					for label in document.get_children():
						if label is Label and label.name != "Signature":
							check(label.get_rect().end.y <= document.SEAL_RECT.position.y, "Clauses au-dessus du sceau")
					var signature: Label = document.get_node("Signature")
					check(signature.get_line_count() == 1 and signature.get_rect().end.x < document.SEAL_RECT.position.x, "Signature à gauche du sceau")
				if DisplayServer.get_name() != "headless":
					if id == "p_titre":
						await get_tree().create_timer(2.2).timeout
					await RenderingServer.frame_post_draw
					var image := get_viewport().get_texture().get_image()
					image.resize(980,540,Image.INTERPOLATE_LANCZOS)
					image.save_png("res://.godot/"+id+".png")
				if id == "p_pli":
					var long_name := "Maximilien de Montfaucon"
					var signed_copy = spread._insert
					signed_copy.set_signature(long_name)
					var long_label: Label = signed_copy.get_node("Signature")
					check(long_label.text == long_name and long_label.get_line_count() == 1 and long_label.get_rect().end.x < signed_copy.SEAL_RECT.position.x, "Signature longue")
					if DisplayServer.get_name() != "headless":
						await RenderingServer.frame_post_draw
						get_viewport().get_texture().get_image().save_png("res://.godot/p_pli_long.png")
					signed_copy.set_signature("Aloïs")
			if SPEECH_TAGS.has(id):
				var phrase: String = SPEECH_TAGS[id]
				check(spread._left.get_parsed_text().contains(phrase) or spread._body.get_parsed_text().contains(phrase), id + " incise isolée")
			if id == "p_porte":
				check(not spread._body.get_parsed_text().begins_with("lanterne s’arrête."), "Phrase de la lanterne coupée")
			if spread._left.visible and not spread._plate.visible and spread.is_linear and spread.continuation.is_empty():
				# Short turns preserve a reveal on the facing illustration.
				if id in ["i2_gardienne","i4_retour_colin"]:
					var turn := story_text(spread)
					if id == "i2_gardienne":
						check(turn.ends_with("Aucune n’est cachetée."), "Le tiroir s’ouvre avant la planche")
					else:
						check(turn.contains("civière") and not turn.contains("tresse jaune"), "La petite attend au poste")
					check(spread._left.get_content_height() >= 300 and spread._body.get_content_height() >= 150, id + " page trop courte")
				elif id in ["i1_annee","i1_cloche","i1_fin_exercice","i1_parvis","i1_quatrieme","i1_retour_place","i1_silence_marrek","i1_survivant"]:
					var lh: int = spread._left.get_content_height()
					var rh: int = spread._body.get_content_height()
					check(lh+rh>=440 and mini(lh,rh)>=150 and spread._left.offset_top==spread._body.offset_top,id+" transition courte "+str([lh,rh]))
				elif id in ["i4_treuil","i4_sortie_eglise","i4_pari"]:
					# Short dialogue before the chain and the final homecoming.
					check(spread._left.get_content_height() >= 200 and spread._body.get_content_height() >= 120, id + " double page déséquilibrée")
				elif id in ["i3_rue","i3_ordonnance"]:
					var ending := "un dernier clou." if id == "i3_rue" else "le nom de la marchande."
					check(spread._body.get_parsed_text().ends_with(ending), id + " point de coupe")
					check(spread._left.get_content_height() >= 300 and spread._body.get_content_height() >= 150, id + " page trop courte")
				else:
					check(spread._left.get_content_height() >= 500, id + " marge basse excessive")
			if spread.decision_pending:
				check(id=="i4_choix" and spread._plate.visible and not spread._actions.visible,"Le maillon avant les décisions")
				spread._arrow.pressed.emit()
				if layout._page_flip.turning: await layout._page_flip.flip_finished
				await get_tree().process_frame
				check(not spread._body.visible and spread._actions.visible and spread._choices.get_child_count()==story._current_choices.size(),"Décisions sur la page suivante")
			elif not spread.is_linear and not spread._body.visible:
				check(spread._left.visible and spread._actions.visible and spread._actions.position.y>=92 and spread._choices.size.y<=spread._actions.size.y+1,id+" alternatives en regard")
			elif not spread.is_linear:
				var gap = spread._actions.position.y - spread._body.position.y - spread._body.get_content_height()
				check(gap >= 0 and gap <= 35, id + " espace avant choix")
			for column in [spread._left,spread._body]:
				if column.visible:
					var printed: String = column.get_parsed_text()
					check(not printed.contains("\u2003") and not printed.contains("\u2014") and not printed.contains("\u2013"), id + " typographie")
					check(column.get_content_height() >= 120,id + " page trop courte")
			while not spread.continuation.is_empty():
				var remaining: String = spread.continuation
				check(spread._arrow.visible and not spread._actions.visible,id+" suite avant le choix")
				spread._arrow.pressed.emit()
				if layout._page_flip.turning: await layout._page_flip.flip_finished
				await get_tree().process_frame
				await get_tree().process_frame
				check(story.get_current_scene_id()==id and not spread._plate.visible,id+" même scène sans répéter la planche")
				check(spread.continuation.length()<remaining.length(),id+" progression")
				for col in [spread._left,spread._body]:
					check(col.get_content_height()<=col.size.y+1 and col.get_content_height()>=120,id+" suite cadrée")
				prose += " "+story_text(spread)
			check(spread.is_linear==story._in_continue_mode,id+" choix finaux")
			if id == "p_porte":
				var passage = prose
				check(passage.contains("trois pas") == (branch == 1),"Escorte")
				check(passage.contains("Pour la manche") == (branch == 0),"Aide")
				check(passage.contains("du coin de l’œil") == (branch == 3),"Départ")
			if id == "p_titre":
				story.session._save()
				story.vars.clear()
				check(story.session._load_save(), "Reprise")
				if layout._page_flip.turning:
					await layout._page_flip.flip_finished
				check(story.vars.get("nom") == "Aloïs" and story.get_current_scene_id() == id, "Nom et page")
				check(bool(story.vars.get("medaillon",0)) == (branch == 0), "Médaillon avant le seuil")
			if id == "i1_matin" and route > 0:
				story.session._save()
				story.vars.clear()
				check(story.session._load_save() and story.get_current_scene_id() == id,"Reprise au matin")
			var choice := 0
			var gate := route % 8
			match id:
				"i1_derniere":
					check(not prose.contains("Veyr") and prose.contains("aube")==not stayed and prose.contains("portes de l’écurie")==stayed, "Discrétion et départ des muletiers")
					check(prose.contains("leçon") == not bool(story.vars.get("exercice_colin",0)), "Dernière leçon")
					if route == 10 and not stayed:
						choice = 1
						stayed = true
				"i1_tournee": choice = route/2%2
				"i1_ysilde": choice = route%2
				"i1_verre":
					check(prose.contains("louche") == (route%2 == 1), "Promesse à Perrine")
					check(not journal.contains("dormir chez Ysilde"),"Aucun souvenir anticipé")
				"i1_reveil_cloches":
					check(prose.contains("rallumez la bougie") and prose.contains("aucun souvenir"), "Lecture du carnet à la bougie")
					check(spread._body.get_parsed_text().begins_with("Demain, dormir chez Ysilde.") or spread._left.get_parsed_text().begins_with("Demain, dormir chez Ysilde."),"Billet entier en tête de page")
					check(journal.contains("dormir chez Ysilde") and not story.vars.has("palier"), "Note avant le palier")
					check(story.vars.pv == ([24,19][route%2] if route >= 14 else (30 if route==13 else 35)),"Premier repos")
				"i2_matin_trois":
					choice = route%2
					var sum := 0
					for key in build.KEYS:
						sum += int(story.vars[key])
					check(sum == 24 and journal.contains("dormir chez Ysilde"), "Matin du chapitre II")
					if route == 0:
						var before: Dictionary = story.vars.duplicate(true)
						story.restore({"scene":"i1_palier","vars":before.duplicate(true),"flags":story.flags})
						check(story.vars == before and story.get_current_scene_id() == id,"Palier et repos uniques")
				"i2_couvert":
					check(prose.contains("tablier") == (route%2 == 1),"Chope retirée par la bonne personne")
				"i2_sacoche":
					check(not story.vars.has("sacoche_perrine"), "Perrine avait récupéré sa sacoche au marché")
					choice = [0,0,1,2][route%4]
				"i2_courrier":
					check(not story.vars.has("sacoche_perrine"), "Examiner ne donne pas la sacoche")
					check(journal.contains("Sa tournée était prête.") and not journal.contains("J’ai sa sacoche.") and not journal.contains("J’ai laissé sa sacoche à Berthe."), "Tournée avant le choix de la sacoche")
					choice = route%2
				"i2_gue":
					check(prose.contains("sacoche à votre épaule") == (route%2 == 0), "Regard d’Ysilde au gué")
					var bag_line := "J’ai sa sacoche. La lui rendre si je la retrouve." if route%2 == 0 else "J’ai laissé sa sacoche à Berthe."
					check(journal.contains("Sa tournée était prête.") == (route%4 < 2), "Tournée seulement après lecture du courrier")
					if route%4 < 2:
						bag_line = "Sa tournée était prête. " + bag_line
					check(journal.contains(bag_line), "Choix de la sacoche")
					check(prose.contains("Au sec") == bool(story.vars.get("botte_recousue",0)), "Botte au gué")
					if route < 4:
						story.session._save()
						story.vars.clear()
						check(story.session._load_save() and story.get_current_scene_id() == id,"Reprise au gué")
				"i2_mortier":
					check(prose.contains("recousu la main") == not bool(story.vars.get("question_courrier",0)), "Souvenir de Perrine")
					choice = route/2%2
				"i2_reveil": choice = route/4%2
				"i2_grange":
					check(prose.count("Passez la nuit") == 1 and prose.contains("ne font pas la différence") == (route%2 == 1), "Réponse d’Ysilde sur la solde")
					choice = route/4%2
				"i2_refuge":
					check(prose.contains("Ysilde lit") == (route/4%2 == 0), "Carnet montré ou gardé")
					choice = route%2
				"i2_fiches":
					check(prose.contains("médaillon") == (branch < 2), "Anselme chez Ysilde")
					check(not journal.contains("Hugues"), "Hugues encore inconnu")
				"i2_perrine":
					check(prose.contains("tournée") == (branch < 2), "Courrier examiné")
					check(prose.contains("posez la sacoche devant elle") == (route%2 == 0),"Sacoche chez Ysilde")
					choice = route/8%2
				"i2_quinze":
					check(prose.contains("âge") and prose.contains("Me manque déjà."), "Âge inconnu et mot d’Ysilde")
					check(not journal.contains("Éléonore est venue chez Ysilde"), "Visite encore inconnue")
					check(journal.contains("quinzième fiche"), "Fiche de Perrine")
				"i2_trois":
					check(journal.contains("Éléonore est venue chez Ysilde") and prose.contains("Les trois premières fiches"), "Visite d’Éléonore et lettre")
					check(journal.contains("Hugues") and not journal.contains("pensait avoir sauvé"), "Lecture du mur")
					choice = route/2%2
				"i2_charge":
					check(prose.contains("pas recopié") == not bool(story.vars.get("date_convocation",0)), "Date de la convocation")
					check(journal.contains("pensait avoir sauvé"), "Lettre des trois disparitions")
				"i2_avance":
					choice = int(route%8 < 4)
				"i2_depart":
					check(not story.vars.has("contrat_abandonne") and story._current_choices[1].hint.contains("150"), "Départ encore réversible")
					choice = int(route%8 < 2)
				"i2_reponse":
					check(not story.vars.has("contrat_abandonne") and not story.vars.has("promesse_ysilde"), "Libre de répondre à Ysilde")
					choice = route/2%2
				"i2_retour":
					check(story.vars.get("promesse_ysilde") == 1-route/2%2, "Promesse distincte de la poursuite")
					check(journal.contains("J’ai promis à Ysilde") == bool(story.vars.promesse_ysilde), "Promesse au carnet")
					check(prose.contains("cher la question") == bool(story.vars.promesse_ysilde), "Réaction à la réponse")
					check(prose.contains("reprenez la sacoche") == (route%2 == 0), "Reprise de la sacoche")
					story.session._show_sheet()
					var sheet = story.session.sheet
					sheet.pages.enabled = false
					sheet.switch(3)
					sheet.choose_section(2)
					sheet.show_note(0)
					await get_tree().process_frame
					var body: Label = sheet.content.get_node("Note")
					check(body.text == notes[0].text and body.get_rect().end.y < 650, "Contrat lisible dans le carnet")
					sheet.close()
					story.session._save()
					story.vars.clear()
					check(story.session._load_save() and story.get_current_scene_id() == id and story.vars.get("promesse_ysilde") == 1-route/2%2, "Promesse après reprise")
				"i2_cinquante":
					check(story.vars.get("contrat_abandonne") == 1 and not story.vars.has("promesse_ysilde"), "Abandon confirmé")
					check(prose.contains("confiez à Berthe") == (route%2 == 0), "Sacoche confiée avant le départ")
					check(journal.contains("quitté Brumeval") and not journal.contains("Retourner voir Aldren"), "Contrat clos")
				"i2_fin_visites": choice = 1
				"i2_releve_poste":
					check(prose.contains("couturière") and not prose.contains("malle"),"La relève avant la malle")
				"i2_perron":
					check(prose.strip_edges().begins_with("Derrière les étals jaunes") and not prose.contains("couturière"),"Le perron de Lise")
					choice = int(route%4 < 2)
				"i2_malle": choice = 0
				"i2_voisin": choice = 0
				"i2_barrer": choice = 2
				"i2_abri":
					check(prose.contains("manger votre part") and not story.vars.get("soins_ysilde_j3",0),"Arrivée avant le souper")
				"i2_souper":
					check(not prose.contains("Constance est vivante") and prose.contains("Et Éléonore, toujours rien"),"Souper sans visite")
				"i2_crue":
					check(prose.contains("à bout de bras"),"Souliers hors de l’eau")
					check(story._current_choices.size() == 3+int(story.vars.botte_recousue),"Couture au gué")
					choice = [0,1,2,2][route%4]
				"i2_main":
					check(not prose.contains("vous mentez"),"Aucune preuve sans visite")
				"i2_rapport": choice = route%2
				"i2_berge_gue":
					check(prose.contains("mon écriture") and prose.contains("Anselme") == (story.vars.anselme == "escorte"),"Registre et escorte")
				"i2_lisiere":
					check(prose.contains("trois bottes") == bool(story.vars.get("bottes_vues",0)),"Indice de la lisière")
				"i2_hauteurs": choice = 1
				"i2_offres": choice = 0 if story.vars.get("confiance_gaspard",0) else story._current_choices.size()-2
				"i2_hommes": choice = story._current_choices.size()-1
				"i3_courrier":
					check(story.vars.sacoche_perrine==1-route%2,"Sacoche à Karn")
					choice = 1 if route%4==0 else 0
				"i4_carnet":
					var note: String = StoryLoader.get_scene("i1_reveil_cloches").text[1]
					check(spread._body.get_parsed_text().begins_with(note) or spread._left.get_parsed_text().begins_with(note),"Même billet entier au clocher")
				"i3_matin_karn":
					var total := 0
					for key in build.KEYS:
						total += int(story.vars[key])
					check(total==28 and story.vars.palier==3 and story.vars.jour==6,"Troisième palier")
					check(story.vars.lettre_perrine==1 and not prose.contains("Lise"),"Lettre et appel anonyme")
					if route==2:
						var before: Dictionary = story.vars.duplicate(true)
						story.restore({"scene":"i3_palier","vars":before.duplicate(true),"flags":story.flags})
						check(story.vars == before and story.get_current_scene_id()==id,"Troisième palier unique")
				"i3_aube":
					var total := 0
					for key in build.KEYS:
						total += int(story.vars[key])
					check(total==26 and story.vars.palier==2 and story.vars.jour==5,"Deuxième palier")
					if route==2:
						var before: Dictionary = story.vars.duplicate(true)
						story.restore({"scene":"i2_palier","vars":before.duplicate(true),"flags":story.flags})
						check(story.vars == before and story.get_current_scene_id()==id,"Deuxième palier unique")
					choice = route%2
				"i3_chemins":
					check(story.vars.soins_ysilde_j5==1-route%2,"Soin facultatif")
					choice = route/2%2
				"i3_poste","i3_lisiere":
					check((id=="i3_poste")==bool(route/2%2),"Deux chemins")
				"i3_feuille":
					check(story.vars.noms_copies==6 and prose.contains("déteste les oignons"),"Reconnaissance")
				"i3_tresse":
					check(story.vars.noms_copies==7 and journal.contains("Dix-septième appel"),"Colin au carnet")
					check(prose.contains("ouvert la main")== (not bool(story.vars.get("aide_colin",0))),"Souvenir du gué")
				"i2_ligne_vide": check(story.vars.get("noms_copies")==6,"Noms du mur")
				"i2_prime":
					check(prose.contains("cloué ça hier soir"),"Avis d’Aubin avant l’appel")
				"i2_grilles":
					check(story.vars.get("preparatifs_finis",0) == 1 and not story.vars.has("sort_recu") and not story.vars.has("sort_loups"),"Manoir sans détours")
				"i2_seize":
					check(known.aubin.contains("Perdu à la lisière") and known.aubin.contains("la couture de ma botte")== (story.vars.secours_gue=="botte"),"Aubin au gué")
					check(known.colin.contains("blessé à la main")== (route%4==3),"Main de Colin au gué")
					check(prose.contains("vu Ysilde les écrire"),"Écriture de la fiche de Perrine")
					check(story.vars.get("rapport_gue") == 1 and story.vars.aide_colin == int(route%4 != 3),"Rapport de Colin")
				"i2_releve":
					check(not journal.contains("Prévenir Marrek") and not journal.contains("Vivante, au clocher") and not journal.contains("Je mentais."),"Enquête interrompue")
					check(prose.contains("nom de son fils") and not story.vars.sacoche_perrine and not story.vars.get("souvenir_perrine",0), "Épilogue de la couturière")
				"i1_aldren":
					check(not journal.contains("descendue il y a 27 ans"),"La date attend la réponse d’Aldren")
				"i1_question_cloche":
					check(journal.contains("descendue il y a 27 ans"),"La date est inscrite dans le carnet")
					choice = route / 2 % 2
				"i1_etriers":
					check(route/2%2 == 1 and prose.contains("étriers") and spread._plate.visible,"Clocher visible après la montée uniquement")
				"i1_cloche":
					check(prose.contains("Karn"), "Nom de Karn sur le chemin commun")
					check(story._current_choices.size() == 1 + route%2,"Constance après Tobin uniquement")
					check(prose.contains("linge") == (route/2%2 == 1),"Attache ou ordre")
					choice = route/4%2 if route%2 else 0
				"i1_constance_aldren":
					check(prose.contains("pierres") == bool(story.vars.get("lest_connu",0)), "Lest devant Aldren")
				"i1_relais":
					check(prose.contains("fourreau") == (route in [11,12]), "Souvenir de la menace")
				"i4_pilier": choice = 3
				"i1_prets":
					check(story._current_choices.size() == 2 + int(story.vars.get("soupcon_karn",0)), "Carte de Karn uniquement après Gaspard")
					choice = int(route == 5)
				"i1_carte_karn":
					check(story.vars.get("soupcon_karn",0) == 1 and journal.contains("recopiée"), "Carte montrée par Aldren")
				"i1_signet":
					check(prose.contains("reconnaissez") == bool(story.vars.get("barre_des_t",0)), "Crochet du signet")
					check(journal.contains("écouter les vivants"), "Signet dans le carnet")
					if route in [0,1]:
						story.session._save()
						story.vars.clear()
						check(story.session._load_save() and story.get_current_scene_id() == id,"Reprise sur le signet")
						if layout._page_flip.turning:
							await layout._page_flip.flip_finished
						check(story_text(spread) == prose, "Même lettre après la reprise")
						story.session._show_sheet()
						var sheet = story.session.sheet
						sheet.pages.enabled = false
						sheet.switch(3)
						sheet.choose_section(1)
						sheet.show_note(sheet.group.find_custom(func(n): return n.title=="Le signet d’Éléonore"))
						await get_tree().process_frame
						var body: Label = sheet.content.get_node("Note")
						check(body.text.contains("écouter les vivants") and body.get_rect().end.y < 650, "Signet lisible dans le carnet")
						sheet.close()
				"i1_garcon":
					check(prose.contains("date") == bool(story.vars.get("date_convocation",0)), "Date recopiée devant Aldren")
					choice = route/2%2
				"i1_cordon","i1_silence_marrek":
					check(story._current_choices.size() == 2-route%2,"Comparaison après l’église uniquement")
					choice = route/4%2 if route%2 == 0 else 0
				"i1_consigne": choice = 2 if gate == 6 else route % 2
				"i1_sarcasme": choice = 0
				"i1_passage": choice = 0 if gate == 0 else (1 if gate in [1,2] else 2)
				"i1_pression": choice = 1 if gate == 5 else (2 if gate == 7 else 0)
				"i1_dates":
					check(bool(story.vars.get("grille_ouverte",0)) == (gate in [0,1,3,5]),"Accès au cimetière")
					check(prose.contains("relevé") == (gate not in [0,1,3,5]),"Source des dates")
					choice = route % 2
				"i1_tobin": choice = route % 3 if route < 8 else story._current_choices.size()-1
				"i1_corde","i1_quatrieme":
					check(story._current_choices.size() == 2-int(story.vars.get("lest_connu",0)), "Une digression chez Tobin, poids du cercueil toujours accessible")
					check(story._in_continue_mode == bool(story.vars.get("lest_connu",0)), "Départ automatique après les pierres et une digression")
					choice = 0
				"i1_lest":
					if story.vars.get("corde_tobin",0) or story.vars.get("quatrieme_tombe",0):
						check(story._in_continue_mode,"Pas de seconde digression après les pierres")
					choice = 0
				"i1_chute","i1_fin_exercice":
					check(prose.contains("tresse") and story._in_continue_mode,"Tresse et retour sans bouton")
				"i1_marrek":
					if route == 2:
						check(story.vars.get("corde_tobin",0) and story.vars.get("lest_connu",0), "Pierres après le clocher")
					check(journal.contains("contenaient des pierres") == bool(story.vars.get("lest_connu",0)),"Lest facultatif")
					check(journal.contains("Vingt-sept ans") == (route%2 == 0),"Intervalle")
					choice = route % 2
				"i1_aubin","i1_boutons": choice = route % 2
				"i1_lise","i1_convocation": choice = route / 2 % 2
				"i1_exercice": choice = int(route >= 7)
				"i1_essai","i1_parade":
					await get_tree().process_frame
					await get_tree().process_frame
					var attack := id == "i1_essai"
					for i in 2:
						var button: Button = spread._choices.get_child(i)
						var hint: Label = button.get_node("Hint")
						check(hint.get_minimum_size().x <= button.size.x - 68, "Indication lisible " + hint.text)
						check(not hint.text.contains("−4"), "Malus déjà inclus dans la difficulté")
					if attack:
						check(spread._choices.get_child(1).text.contains("Difficile") and story._current_choices[1].roll.modifier == -4, "Puissante")
					choice = 2 if route == (4 if attack else 5) else route % 2
				"i1_ouverture": choice = 2 if route == 6 else route % 2
				"i1_survivant":
					check(story._current_choices.size() == (2 if search else 1) and story._in_continue_mode == not search,"Roue de cuivre")
					choice = int(search and route % 2 == 1)
				"i1_marches":
					var testimony = spread._left.get_parsed_text()+spread._body.get_parsed_text()
					check(testimony.contains("La voix") == (branch == 2),"Voix sur la route")
				"i1_memoire": choice = route / 4 % 2
				"i1_place":
					check(prose.contains("quatre jours") == not bool(story.vars.get("rapprochement_parents",0)), "Jour 2, quatre jours depuis le départ")
					choice = 0
					if route > 0:
						story.session._save()
						story.vars.clear()
						check(story.session._load_save() and story.get_current_scene_id() == id,"Reprise sur la place")
					story.session._show_sheet()
					var sheet = story.session.sheet
					check(sheet.notes == notes and notes.size() >= 5, "Carnet après reprise")
					check(journal.contains("première sonnerie") == (route / 2 % 2 == 0), "Date recopiée")
					check(journal.contains("Deux parents") == (route / 4 % 2 == 0), "Rapprochement choisi")
					check(journal.contains("aller à Karn") == bool(story.vars.get("soupcon_karn",0)), "Piste de Karn")
					check(journal.contains("tampon") == bool(story.vars.get("tampon_lise",0)), "Pain dessiné")
					sheet.pages.enabled = false
					sheet.switch(3)
					for section in 3:
						sheet.choose_section(section)
						for i in sheet.group.size():
							if i==0: sheet.show_note(0)
							else: sheet.turn_note(1)
							await get_tree().process_frame
							var body: Label = sheet.content.get_node("Note")
							check(body.text == sheet.group[i].text and body.get_rect().end.y < 650 and body.get_rect().end.x < 1350, "Cadrage du carnet " + sheet.group[i].title)
						if sheet.group.size()>1:
							sheet.turn_note(-1)
							check(sheet.note_index == sheet.group.size()-2, "Retour dans le carnet")
					sheet.close()
				"i1_arrivee":
					if route == 15:
						story.vars.nom = "Maximilien de Montfaucon"
				"i1_voisine":
					check(spread._choices.get_child_count() == 2, "Témoignage")
					choice = 0 if route < 8 else 1
				"i1_prix":
					check(story.vars.couronnes == 50,"Avance")
					if route >= 14:
						story.vars.pv = 1
					choice = route % 2
				"i1_feu":
					if route >= 14:
						check(story.vars.pv == (6 if route == 14 else 1),"Soin du repas")
				"i1_gue": choice = route / 2 % 2
				"i1_table": choice = route / 4 % 2
				"i1_questions":
					choice = 3 if order.is_empty() else order[0]
					if story.vars.get("questions_veyr",0) == 1:
						story.session._save()
						story.vars.clear()
						check(story.session._load_save(), "Reprise chez Gaspard")
						check(spread._choices.get_child_count() == 3, "Questions restantes")
						choice = order[1] - int(order[0] < order[1])
				"i1_portrait","i1_prime","i1_karn","i1_ecriture","i1_limites","i1_soupcon":
					if route >= 10 or id in ["i1_ecriture","i1_limites","i1_soupcon"]:
						choice = story._current_choices.size() - 1 - int(story.vars.questions_veyr < order.size())
				"p_avance": choice = 0 if read_contract else 1
				"p_virage": choice = 0 if search else 1
				"p_sanglier": choice = int(boar < 2)
				"p_choix": choice = branch
			# Loading a save above reopens the scene on its first spread.
			while spread.decision_pending or not spread.continuation.is_empty():
				spread._arrow.pressed.emit()
				if layout._page_flip.turning: await layout._page_flip.flip_finished
			if spread.winch.visible:
				var previous_id: String = story.get_current_scene_id()
				spread.winch.pull()
				await get_tree().create_timer(.7).timeout
				check(story.get_current_scene_id()!=previous_id,"Traction au treuil")
			elif spread.is_linear:
				spread._arrow.pressed.emit()
			else:
				spread._choices.get_child(choice).pressed.emit()
				if not story._pending_roll.is_empty():
					var trial = story.session.get_child(-1)
					if id == "p_sanglier":
						await trial.landed(8 if boar==0 else 7)
						trial.keep.pressed.emit()
						check(story.get_current_scene_id()==("p_cloches" if boar==0 else "p_chute"),"Agilité 13 au galop")
						continue
					if id in ["i3_avis","i3_partage"]:
						await trial.landed(1 if route%2 else 20)
						trial.keep.pressed.emit()
						continue
					if id in ["i3_ordre","i3_ressemblance"]:
						await trial.landed(20)
						trial.keep.pressed.emit()
						continue
					if id in ["i1_pression","i1_passage"]:
						await trial.landed(18 if gate in [1,3] and route != 9 else 2)
						check(trial.keep.visible and trial.fate.visible == not trial.success,"Destin à la grille")
						if route == 9:
							trial.fate.pressed.emit()
							await trial.landed(20)
							check(not trial.fate.visible and story.vars.destin == 2, "Relance unique à la grille")
							continue
						trial.keep.pressed.emit()
						continue
					check(trial.data != null and not is_same(trial.data, story.vars), "Copie pour Colin")
					var face: int = [1,20,2,18][route % 4]
					await trial.landed(face)
					check(trial.keep.visible and not trial.fate.visible,"Exercice sans destin")
					trial.keep.pressed.emit()
					check(story.vars.jet_colin == ["un","vingt","rate","reussi"][route % 4],"Jet de Colin")
		var departed := route%8 < 2
		check(story.get_current_scene_id() == ("fin_cinquante" if departed else "i4_fin_verite"), "Fin parcours %d, arrêt %s" % [route,story.get_current_scene_id()])
		check(game._end_screen._title_label.text == ("Cinquante couronnes" if departed else "Le poids de la vérité"), "Écran de fin")
		check(story.vars.get("vu_parvis") == 1 and story.vars.get("vu_grille") == 1, "Deux approches")
		check(story.vars.get("signet_lu") == 1 and story.vars.get("entretien_aldren") == 1,"Église")
		check(bool(story.vars.get("lien_cloche",0)) == (route/4%2 == 0),"Rapprochement des dates dans les deux ordres")
		check(bool(story.vars.get("botte_recousue",0)) == (route % 2 == 0),"Aubin")
		check(bool(story.vars.get("tampon_lise",0)) == (route / 2 % 2 == 0),"Tampon de Lise")
		check(bool(story.vars.get("cuivre_decrit",0)) == (search and route % 2 == 0),"Charrette")
		check(story.vars.get("convocation_vue") == 1 and bool(story.vars.get("date_convocation",0)) == (route / 2 % 2 == 0),"Convocation")
		check(bool(story.vars.get("exercice_colin",0)) == (route < 9 or route in [11,12]) and story.vars.destin == (2 if route == 9 else 3),"Colin")
		check(story.vars.get("temoignage_anselme") == (story.vars.anselme if route < 8 else "reserve"), "Voisine")
		check(story.vars.get("piste_couturiere") == 1 and not story.vars.get("sacoche_perrine") and bool(story.vars.get("sacoche_confiee",0)) == (not departed and route%4==0), "Sacoche gardée à Karn puis restituée")
		check(bool(story.vars.get("souvenir_perrine",0)) == (not departed and route%4==2), "Sacoche rendue")
		check(story.vars.get("contrat_relu") == read_contract,"Contrat")
		check(story.vars.get("charrette_examinee") == search,"Charrette")
		check(story.vars.get("anselme") == ["aide","escorte","question","passe"][branch],"Anselme")
		check(bool(story.vars.get("medaillon",0)) == (branch < 2),"Médaillon")
		check(story.vars.couronnes == (37 if route % 2 == 0 else 40) - (5 if route%8 == 5 else 0) + (150 if not departed and not story.vars.get("solde_abandonne",0) else 0),"Dépenses et solde du contrat")
		check(story.vars.get("confidence_marrek") == (1 if route%2 == 0 else 0),"Confidence à Marrek")
		check(story.vars.get("questions_veyr",0) == order.size(),"Nombre de questions")
		for i in 3:
			check(bool(story.vars.get(["question_portrait","question_prime","question_karn"][i],0)) == order.has(i),"Question")
		check(story.vars.get("lettre_eleonore") == int(not departed) and story.vars.get("germain_note") == 1,"Lettre rendue en cas de départ")
		check(story.vars.get("nuits_payees") == 0 and story.vars.get("jour") == (3 if departed else 6),"Repos")
		check(story.vars.pv == story.vars.pv_max,"Deuxième nuit")
		check(stayed == (route == 10),"Retour sur la place")
	layout._page_flip.enabled = false
	game._book.show()
	var long_text := "« Par ici », dit le garde en levant sa lanterne. ".repeat(85).strip_edges()
	var labels: Array[String] = ["Entrer","Attendre"]
	game._book.set_headings("Test","Le garde","")
	game._book.set_page(long_text,labels)
	var read := PackedStringArray()
	for turn in 20:
		await get_tree().process_frame
		for column in [spread._left,spread._body]:
			check(column.get_content_height() <= column.size.y,"Passage long")
			read.append(column.get_parsed_text().strip_edges())
		if not spread.is_linear:
			break
		spread._arrow.pressed.emit()
	check(read.size() > 2 and " ".join(read).replace("\n"," ") == long_text, "Pagination sans perte")
	check(spread._choices.get_child_count() == 2, "Choix après pagination")
	print("Prologue et chapitres I à IV, 16 parcours, ",visited.size()," doubles pages, erreurs ",failures)
	if failures == 0 and not checkpoints.is_empty():
		var file := FileAccess.open("res://tests/karn_checkpoints.json",FileAccess.WRITE)
		check(file != null,"Écriture des points de départ")
		if file:
			file.store_line(JSON.stringify(checkpoints,"\t",false))
			file.close()
	DirAccess.remove_absolute(story.session.file_path)
	game.queue_free()
	await get_tree().create_timer(0.35).timeout
	await get_tree().process_frame
	await get_tree().process_frame
	get_tree().quit(int(failures > 0))

func story_text(spread: GrimoireSpread) -> String:
	var left := spread._left
	var right := spread._body
	return (left.get_parsed_text() + " " + right.get_parsed_text()).replace("\n"," ")
