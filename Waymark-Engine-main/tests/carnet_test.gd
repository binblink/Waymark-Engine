extends Node

const Journal = preload("res://scripts/modules/karn_journal.gd")
var story
var session
var sheet
var failures := 0
var graphical := DisplayServer.get_name() != "headless"
var folder := "res://.godot/carnet/"

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(message)

func open() -> void:
	session._show_sheet()
	sheet = session.sheet
	sheet.pages.enabled = false
	sheet.switch(3)

func keyboard(key: Key) -> void:
	for down in [true,false]:
		var event := InputEventKey.new()
		event.keycode = key
		event.pressed = down
		Input.parse_input_event(event)
		await get_tree().process_frame

func test_keys(state: Dictionary) -> void:
	story.restore(state)
	session.menu.reduced = true
	open()
	sheet.pages.enabled = true
	sheet.content.get_node("Section0").grab_focus()
	await keyboard(KEY_TAB)
	check(sheet.content.get_node("Section1").has_focus(),"Intercalaire accessible par Tab")
	await keyboard(KEY_ENTER)
	check(sheet.pages.turning and sheet.section==1,"Animation et clavier en mode réduit")
	if sheet.pages.turning: await sheet.pages.flip_finished
	check(sheet.content.get_node("Entry0").has_focus(),"Focus après changement de partie")
	await keyboard(KEY_ENTER)
	if sheet.pages.turning: await sheet.pages.flip_finished
	check(sheet.note_index==0 and sheet.content.has_node("Note"),"Ouverture au clavier")
	sheet.close()
	session.menu.reduced = false

func capture(size: Vector2i, label: String) -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	var screen := get_viewport().get_visible_rect()
	for item in sheet.content.get_children():
		if item is Button or item is Label:
			check(screen.encloses(item.get_global_rect()),"Hors écran "+item.name)
		if item is Label and item.name=="Note":
			check(item.get_theme_font_size("font_size")>=26,"Taille "+label)
			check(item.get_line_count()<=item.get_visible_line_count(),"Texte coupé "+label)
			check(item.get_rect().end.y<650,"Hauteur "+label)
		if item is Button and item.name.begins_with("Section"):
			check(item.size.y<=85 and item.size.x<=220,"Intercalaire "+item.text)
	if graphical:
		await RenderingServer.frame_post_draw
		var im := get_viewport().get_texture().get_image()
		check(im.get_size()==size,"Format "+str(im.get_size()))
		check(im.save_png(folder+str(size.x)+"_"+label+".png")==OK,"Capture "+label)

func son_entry(data: Dictionary, scene: String) -> String:
	for note in Journal.entries(data,scene):
		if note.id == "fils":
			return note.text
	return ""

func test_son() -> void:
	var data := {"contrat_relu":true,"convocation_vue":1,"entretien_aldren":1,"date_convocation":1}
	var description := "Dix-neuf ans. Disparu depuis près de deux semaines. Chemise bleue, un bouton en moins au col, un autre au poignet gauche."
	var date := "Rendez-vous le jour de la première sonnerie."
	var original := description + "\n\nAldren me renvoie au conseil pour la charge honorifique. La mère garde la convocation.\n\n" + date
	check(son_entry(data,"i2_main")==original,"Garçon jamais trouvé")
	data.garcon_entendu = 1
	check(son_entry(data,"i2_main")==original+"\nIl est vivant. Je l’ai entendu derrière la porte. Mortemer a signé l’ordre de l’enfermer.","Garçon seulement entendu")
	data.erase("garcon_entendu")
	data.rencontre_garcon = 1
	var known := description+"\n"+date+"\nIl devait remplacer Constance au clocher de Karn. Éléonore l’a averti.\n"
	var outcomes := {
		"libre":"Il est sorti. Il retrouvera sa mère ce soir.",
		"promesse":"Je lui ai promis de chercher un autre moyen de faire taire les cloches.",
		"voyage":"Il ira à Karn avec Aldren. Il s’est réservé le droit de refuser."
	}
	for choice in outcomes:
		data.choix_garcon = choice
		check(son_entry(data,"i2_main")==known+outcomes[choice],"Fin de la piste de la convocation "+choice)
	data.choix_garcon = "voyage"
	data.meche_vue = 1
	var tower := known+"Il est monté au clocher. Il veut que je le regarde dans les yeux avant de lui demander quoi que ce soit."
	check(son_entry(data,"i4_tirage")==known+outcomes.voyage,"Voyage avant la demande")
	check(son_entry(data,"i4_regard")==tower,"Demande au clocher")
	data.refus_garcon = 1
	check(son_entry(data,"i4_choix")==tower+"\nJe n’ai pas voulu lui promettre de dire à sa mère que c’était moi. Il a dit non.","Fiche après le refus")
	data.erase("date_convocation")
	check(not son_entry(data,"i4_choix").contains(date),"Date non découverte")

func _ready() -> void:
	test_son()
	var game = load("res://scenes/story/game_demo.tscn").instantiate()
	add_child(game)
	story = game._narrative
	session = story.session
	session.preview = true
	session.file_path = "user://carnet_%d.json" % Time.get_ticks_usec()
	var states = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	# Check the first known facts on the uninterrupted, church-first route.
	var first := {
		"p_pli":["eleonore","gaspard"],"p_cloches":["route"],"i1_berthe":["berthe"],
		"i1_feu":["mortemer"],"i1_gue":["mathilde"],"i1_table":["germain"],
		"i1_perrine":["perrine"],"i1_course":["couturiere","aubin"],"i1_lise":["lise"],
		"i1_colin":["colin"],"i1_convocation":["fils","aldren"],"i1_consigne":["tobin"],
		"i1_dates":["constance"],"i1_marrek":["marrek"],"i1_ysilde":["ysilde"]
	}
	var expected := []
	for key in states:
		expected.append_array(first.get(key,[]))
		var page: Dictionary = states[key]
		var people := Journal.entries(page.vars,page.scene).filter(func(n): return n.section==Journal.PEOPLE)
		var ids := people.map(func(n): return n.id)
		ids.sort()
		expected.sort()
		check(ids==expected,"Apparition des fiches "+key)
		for person in people:
			if person.id=="route":
				check((person.title=="Anselme")== (page.vars.has("temoignage_anselme") or key in ["i1_matin","i1_voisine"]),"Nom du vieil homme "+key)
		if key=="i1_palier": break
	var errands: Dictionary = states.i1_palier.vars.duplicate(true)
	errands.merge({"peage":"libre","fer":"deux","moulin_visite":1},true)
	var all_notes := Journal.entries(errands,"i1_carte")
	check(all_notes.filter(func(n): return n.section==Journal.BUSINESS).map(func(n): return n.title)==["Le contrat","Le péage","La forge"],"Affaires")
	check(all_notes.any(func(n): return n.title=="Le moulin" and n.section==Journal.LEADS),"Moulin")
	var longest := {}
	var sample := {}
	var variants: Array = states.values()
	# The reference route returns the bag without first examining the letters.
	var mail: Dictionary = states.i3_matin_karn.duplicate(true)
	mail.vars.courrier_examine = 1
	variants.append(mail)
	var full: Dictionary = states.i4_choix.duplicate(true)
	full.vars.merge({"courrier_examine":1,"choix_garcon":"voyage","rencontre_garcon":1,"refus_garcon":1,
		"date_convocation":1,"medaillon_montre_karn":1,"anselme":"aide","ysilde_peur":1,
		"mortemer_releve":1,"exercice_colin":1,"acces_tobin":"menace","aide_colin":0,
		"secours_gue":"retrait","colin_blesse":1,"issue_marrek":"retrait"},true)
	variants.append(full)
	var old: Dictionary = full.vars.duplicate(true)
	old.erase("ysilde_peur")
	old.erase("mortemer_releve")
	var prior := str(Journal.entries(old,"i4_choix"))
	check(not prior.contains("continuer à gouverner") and not prior.contains("Quarante-six ans"),"Questions facultatives non présumées")
	var present := str(Journal.entries(full.vars,"i4_choix"))
	check(present.contains("continuer à gouverner") and present.contains("Quarante-six ans"),"Questions facultatives retenues")
	check(present.contains("Il a dit non.") and present.contains("Je mentais."),"Refus et promesse au garçon")
	old.erase("refus_garcon")
	for phase in ["i4_voix","i4_attente","i4_garcon","i4_tirage","i4_regard","i4_choix"]:
		var before := str(Journal.entries(old,phase))
		check(before.contains("je le regarde dans les yeux")== (phase in ["i4_regard","i4_choix"]) and not before.contains("Il a dit non."),"Parole du garçon "+phase)
	old.erase("choix_garcon")
	old.erase("rencontre_garcon")
	old.erase("entretien_veyr")
	old.garcon_entendu = 1
	old.copie_saisie = 1
	var heard := str(Journal.entries(old,"i4_choix"))
	check(heard.contains("Je mentais.") and heard.contains("Je l’ai entendu derrière la porte.") and not heard.contains("Il devait remplacer Constance"),"Garçon entendu, copie saisie")
	check(heard.contains("Vivante, au clocher") and not heard.contains("La mère d’Éléonore. Vivante"),"Filiation sans entretien")
	for state in variants:
		var notes := Journal.entries(state.vars,state.scene)
		for note in notes:
			check(note.title not in ["Germain, charpentier","Le médecin de Karn","Sur le rempart","Chez Lise","Le courrier de Karn","Au gué","Sous l’église","Le refus"],"Doublon "+note.title)
			if note.title=="Les pommes rouges":
				check(not note.text.contains("Mathilde"),"Identité de la petite laissée au lecteur")
			if note.id=="mathilde":
				check(not note.text.contains("étal"),"Aucun rapprochement avec l’étal")
		var restored = JSON.parse_string(JSON.stringify(state))
		check(notes == Journal.entries(restored.vars,restored.scene),"Reprise "+state.scene)
		# Only select a screenshot where the player can actually open the journal.
		var page: Dictionary = StoryLoader.get_scene(state.scene)
		if page.get("epilogue",false) or page.has("end") or page.has("combat") or page.has("advancement"):
			continue
		for note in notes:
			if note.section==0 and note.text.length()>longest.get("text","").length():
				longest = note
				sample = state
	print(states.size()," étapes, fiche la plus longue ",longest.title," ",longest.text.length()," caractères")
	story.restore(full.duplicate(true))
	open()
	check(not sheet.notes.any(sheet.unread),"Ancienne sauvegarde après déplacement")
	session.journal_read["Sur le rempart"] = "ancienne note"
	session.journal_read["colin"] = "ancienne fiche"
	var enriched: Dictionary = session._snapshot().duplicate(true)
	sheet.close()
	story.restore(enriched)
	open()
	check(sheet.notes.filter(sheet.unread).map(func(n): return n.id)==["colin"],"Seule la fiche enrichie porte une plume")
	sheet.close()
	story.restore(states.p_route.duplicate(true))
	open()
	check(sheet.notes.is_empty() and not sheet.content.has_node("Section0"),"Vide")
	sheet.close()
	story.restore(states.p_pli.duplicate(true))
	open()
	check(sheet.content.has_node("Section0") and not sheet.content.has_node("Section1") and sheet.content.has_node("Section2"),"Rubriques du contrat")
	check(not sheet.unread(sheet.group[0]),"Ancienne sauvegarde")
	var saved: Dictionary = session._snapshot().duplicate(true)
	saved.vars.question_portrait = 1
	sheet.close()
	story.restore(saved)
	open()
	check(sheet.unread(sheet.group[0]) and not sheet.unread(sheet.group[1]),"Nouvelle ligne sur une ancienne fiche")
	sheet.close()
	story.restore(states.i1_palier.duplicate(true))
	open()
	check(sheet.group.size()==18 and not sheet.notes.any(sheet.unread),"18 personnes connues")
	sheet.close()
	session.journal_read = {}
	session.preview = false
	open()
	var before: Dictionary = story.vars.duplicate(true)
	sheet.content.get_node("Entry0").pressed.emit()
	check(not sheet.unread(sheet.group[0]) and sheet.unread(sheet.group[1]),"Lecture individuelle")
	check(session.slot_data("auto").journal_read==session.journal_read,"Sauvegarde immédiate")
	check(session._save(),"Sauvegarde manuelle")
	sheet.show_note(1)
	sheet.choose_section(2)
	sheet.close()
	check(session._load_save(),"Charger")
	open()
	check(sheet.section==2 and sheet.note_index==-1,"Dernière rubrique")
	sheet.choose_section(0)
	check(not sheet.unread(sheet.group[0]) and sheet.unread(sheet.group[1]),"Lecture restaurée")
	check(story.vars==before,"Aucune conséquence narrative")
	sheet.close()
	session.preview = true
	session.journal_section = 0
	if graphical:
		DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(folder))
		get_window().mode = Window.MODE_WINDOWED
	for size in [Vector2i(1280,720),Vector2i(1024,768),Vector2i(1680,720),Vector2i(1920,1080)]:
		get_window().size = size
		await get_tree().create_timer(.2).timeout
		story.restore(states.i1_palier.duplicate(true))
		session.journal_section = 0
		open()
		await capture(size,"gens")
		sheet.show_note(sheet.group.find_custom(func(n): return n.id=="mathilde"))
		await capture(size,"courte")
		sheet.content.get_node("Section0").pressed.emit()
		check(sheet.note_index==-1,"Retour à la liste")
		sheet.close()
		story.restore(sample.duplicate(true))
		open()
		sheet.show_note(sheet.group.find_custom(func(n): return n.id==longest.id))
		await capture(size,"longue")
		sheet.close()
		story.restore(full.duplicate(true))
		open()
		for id in ["perrine","fils","route","colin","constance","aldren"]:
			sheet.show_note(sheet.group.find_custom(func(n): return n.id==id))
			await capture(size,"anselme" if id=="route" else id)
		sheet.close()
		story.restore(states.i1_palier.duplicate(true))
		session.journal_read.erase("ysilde")
		session.journal_read.erase("perrine")
		session.journal_read.erase("De ma propre main")
		open()
		await capture(size,"plumes")
		sheet.show_note(7)
		check(not sheet.content.has_node("New7"),"Aucune plume sur une fiche lue")
		sheet.turn_note(1)
		check(sheet.note_index==8,"Suivante")
		sheet.back_to_list()
		check(not sheet.content.has_node("New7") and sheet.content.has_node("New17"),"Plumes restantes")
		sheet.close()
	story.restore(states.i4_choix.duplicate(true))
	open()
	for category in 3:
		sheet.choose_section(category)
		var total: int = sheet.group.size()
		for i in total:
			if i==0: sheet.show_note(0)
			else: sheet.turn_note(1)
			await get_tree().process_frame
			var body = sheet.content.get_node("Note")
			check(body.get_line_count()<=body.get_visible_line_count() and body.size.y<=440,"Note entière "+sheet.group[i].title)
		sheet.turn_note(1)
		check(sheet.note_index==total-1,"Fin de rubrique")
		sheet.back_to_list()
		if total>18:
			check(sheet.list_page>0,"Seconde page de notes")
			sheet.content.get_node("Entry18").pressed.emit()
			sheet.content.get_node("Section%d" % category).pressed.emit()
			check(sheet.list_page==1 and sheet.note_index==-1,"Retour à la bonne page")
			sheet.turn_note(-1)
			check(sheet.list_page==0,"Page précédente")
	sheet.close()
	if graphical:
		await test_keys(states.i1_palier.duplicate(true))
		open()
		for i in 3:
			sheet.content.get_node("Section%d" % i).text = ["People I’ve met","Investigation leads","My belongings"][i]
		await get_tree().process_frame
		for i in 3:
			check(sheet.content.get_node("Section%d" % i).size.y<=85,"Libellé anglais")
		sheet.close()
	print("Carnet, erreurs ",failures)
	get_tree().quit(int(failures>0))
