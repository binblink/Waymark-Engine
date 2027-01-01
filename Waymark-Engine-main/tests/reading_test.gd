extends Node

var failures := 0
var game
var story
var layout
var spread
var graphical := DisplayServer.get_name()!="headless"

func check(ok: bool, message: String) -> void:
	if not ok:
		print("FAIL ",message)
		failures += 1

func snap(name_: String) -> void:
	if not graphical: return
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	check(img.save_png("res://.godot/"+name_+".png")==OK,name_)

func words(source: String) -> String:
	return source.replace("\n","").replace(" ","").replace(" ","")

func journal(sample: Dictionary, size: int) -> void:
	story.restore(sample.duplicate(true))
	var session = story.session
	session._show_sheet()
	var sheet = session.sheet
	sheet.pages.enabled = false
	sheet.switch(3)
	for section in 3:
		sheet.choose_section(section)
		for i in sheet.group.size():
			var note: Dictionary = sheet.group[i]
			sheet.show_note(i)
			var all := ""
			var pages: int = sheet.parts.size()
			for j in pages:
				if j>0: sheet.turn_note(1)
				await get_tree().process_frame
				var body: Label = sheet.content.get_node("Note")
				var key := "%s %d / %d" % [note.title,size,j]
				check(body.get_rect().end.y<=650 and body.get_line_count()<=body.get_visible_line_count(),"Note entière "+key)
				check(body.get_theme_font_size("font_size")>=[26,33,38][size] or size==0 and section!=0,key)
				all += body.text
				if note.id=="fils" and j==0: await snap("carnet_fils_"+str(size))
			check(words(all)==words(note.text),"Texte complet "+note.title)
			if pages>1:
				sheet.turn_note(-1)
				check(sheet.note_index==i and sheet.note_part==pages-2,"Retour "+note.title)
	sheet.close()

func add_variants(states: Dictionary) -> void:
	var variants := []
	for id in ["i4_treuil","i4_chaine","i4_maillon","i4_barre","i4_portes"]:
		variants.append([id,"i4_choix",{"pensee_cordon":"enfant"}])
	for i in [0,1]:
		variants.append(["i2_rapport","i2_grilles",{"aide_colin":i}])
		variants.append(["i2_seize","i2_grilles",{"souvenir_colin":i}])
		variants.append(["i2_lanternes","i2_grilles",{"seconde_fraude":i}])
		for lesson in [0,1]:
			for road in [0,"libre"]:
				for mill in [0,1]:
					variants.append(["i1_derniere","i1_carte",{"soir_annonce":i,"exercice_colin":lesson,"peage":road,"moulin_visite":mill}])
		variants.append(["i1_retour_forge","i1_carte",{"fer":"mensonge" if i else "deux","couronnes":62}])
		variants.append(["i1_clous_rates","i1_carte",{"clous_tentes":1,"coupe_tentee":i}])
		variants.append(["i1_coupe_ratee","i1_carte",{"clous_tentes":i,"coupe_tentee":1}])
		variants.append(["i1_chute","i1_chute",{"jet_colin":"vingt" if i else "rate","passe_colin":"parole"}])
		variants.append(["i1_survivant","i1_survivant",{"charrette_examinee":bool(i)}])
		variants.append(["i1_tobin","i1_tobin",{"vu_parvis":i}])
		variants.append(["i1_lest","i1_lest",{"vu_parvis":i,"corde_tobin":0,"quatrieme_tombe":0}])
		variants.append(["i1_lest","i1_lest",{"vu_parvis":1,"corde_tobin":i,"quatrieme_tombe":1-i}])
		variants.append(["i2_talons","i2_carte",{"botte_recousue":i}])
		variants.append(["i2_grille_lavoir","i2_carte",{"aide_colin":i}])
		variants.append(["i2_refus_veyr","i2_grilles",{"registre":i}])
		for kit in [0,1]:
			for scene_id in ["i4_bilan","i4_risque","i4_prix","i4_pari"]:
				if scene_id=="i4_pari" and kit==0: continue
				variants.append([scene_id,"i4_choix",{"choix_garcon":"voyage" if i else "libre","registre":kit,"fiole_ysilde":kit,"issue_sonneur":"vaincu" if i else "apaise"}])
		variants.append(["i1_etabli","i1_carte",{"fer":"deux","couronnes":1+i*26}])
	for known in [0,1]:
		variants.append(["i2_registre","i2_carte",{"initiales_moulin":known}])
		variants.append(["i1_emprunts","i1_prets",{"lecture_prets":known,"soupcon_karn":known}])
		variants.append(["i3_cour","i3_cour",{"avance_mortemer":known}])
	variants.append(["p_cloches","p_cloches",{"critique_sanglier":20,"galop_sanglier":1}])
	variants.append(["p_chute","p_chute",{"critique_sanglier":1}])
	variants.append(["i2_signatures","i2_carte",{"anniversaire_margot":1}])
	for method in ["intelligence","eloquence","gabarit"]:
		for road in ["libre","bloque",0]:
			variants.append(["i1_forge_issue","i1_carte",{"fer":"deux","peage":road,"solution_fer":method}])
	variants.append(["i4_pilier","i4_seuil",{}])
	variants.append(["i4_secours","i4_secours",{"approche_sonneur":"bras"}])
	variants.append(["i4_voix","i4_voix",{"approche_sonneur":"attente"}])
	variants.append(["i4_attente","i4_voix",{"approche_sonneur":"attente"}])
	for approach in ["bras","confusion","attente","fil","pere","silence",""]:
		for kit in [[0,0],[1,0],[1,1]]:
			variants.append(["i4_seuil","i4_seuil",{"approche_sonneur":approach,"registre":kit[0],"fiole_ysilde":kit[1],"fiole_refusee":kit[0]-kit[1],"pv":15,"potions":1}])
	for variant in variants:
		var record: Dictionary = states[variant[1]].duplicate(true)
		record.scene = variant[0]
		record.vars.merge(variant[2],true)
		states["variant_"+str(states.size())] = record

func play_checkpoints(states: Dictionary) -> void:
	var session = story.session
	session.file_path = "user://jets_%d.json" % Time.get_ticks_usec()
	for face in [1,7,8,20]:
		story.restore(states.p_sanglier.duplicate(true))
		await choose(1,face)
		var label := "décider tout de suite" if face==20 else ("prévu qu’il" if face==1 else ("déjà passé" if face==8 else "dérape"))
		check(prose().contains(label),"Sanglier "+str(face))
	for suspicion in [0,1]:
		for face in [1,20,0]:
			start(states.i1_prets,"i1_prets",{"soupcon_karn":suspicion})
			if face:
				await choose(1+suspicion,face)
				check(prose().contains("toutes les voix" if face==20 else "petites croix"),"Aldren")
			check(story._current_choices.size()==1+suspicion+int(face==0),"Choix après lecture")
			story.select_choice(suspicion)
			check(story.get_current_scene_id()=="i1_signet","Traité accessible")
	for road in ["libre","patures","couple","bloque","defaite",0,null]:
		start(states.i1_carte,"i1_chutes",{"peage":road} if road != null else {})
		await choose(0,20)
		var reply := prose()
		check(reply.contains("Quel reçu") == (road in [0,null]), "Clous avant le péage "+str(road))
		check(reply.contains("deux fois") == (road in ["libre"]), "Clous après libération "+str(road))
		check(reply.contains("Puis huit autres") == (road not in [0,null,"libre"]), "Clous après passage "+str(road))
	start(states.i1_carte,"i1_chutes",{})
	await choose(1,20)
	check(prose().contains("dessiner ma paie") and story.vars.fer=="deux","Découpe")
	for known in [0,1]:
		for face in [0,1,20]:
			for decision in 3:
				start(states.i2_carte,"i2_registre",{"initiales_moulin":known})
				await choose(int(face==0),face)
				if face==1: story.select_choice(0)
				if not known:
					check(story.get_current_scene_id()=="i2_anneaux","Alliances")
					story.select_choice(0)
				check(story.get_current_scene_id()=="i2_signatures" and prose().contains("Hugues."),"Signatures")
				check(prose().contains("anniversaire")== (face==20),"Anniversaire")
				story.select_choice(0)
				check(story.get_current_scene_id()=="i2_emprunt" and story._current_choices.size()==3,"Trois issues")
				story.select_choice(decision)
				check(story.vars.sort_alliances==["acte","lettres","silence"][decision],"Décision de Margot")
	for talent in ["Instinct","Esprit analytique"]:
		for face in [7,8,9,10]:
			start(states.i4_seuil,"i4_pilier",{"perception":5,"talent":talent})
			await choose(0,face)
			var threshold := 8 if talent == "Instinct" else 10
			check(story.vars.approche_sonneur == ("bras" if face >= threshold else "confusion"), "Bras du Sonneur "+talent+" "+str(face))
	for choice in 4:
		for face in ([0] if choice==3 else [1,20]):
			for kit in [[0,0],[1,0],[1,1]]:
				start(states.i4_seuil,"i4_pilier",{"registre":kit[0],"fiole_ysilde":kit[1],"fiole_refusee":kit[0]-kit[1]})
				await choose(choice,face)
				var result: String = story.vars.get("approche_sonneur","")
				check(result==(["bras","attente","pere"][choice] if face==20 else (["confusion","fil","silence"][choice] if face else "")),"Approche")
				check(prose().contains("Hier, dans la rue")== (kit[0]==0 and choice!=1),"Marchande")
				check(story._current_choices.size()==2+kit[1],"Accès au seuil")
				session._save()
				story.vars.clear()
				check(session._load_save() and story.get_current_scene_id()=="i4_seuil" and story.vars.get("approche_sonneur","")==result,"Reprise de l’approche")
				story.select_choice(1+kit[1])
				check(story.get_current_scene_id()=="i4_retour","Retour possible")
				story.select_choice(0)
				check(story.get_current_scene_id()=="i4_seuil","Retour sans second jet")
				if kit[1]:
					story.select_choice(0)
					check(prose().contains("Vous ne reculez pas.")==(result=="bras"),"Fiole et main")
				for travel in ["libre","voyage"]:
					start(states.i4_voix,"i4_voix",{"choix_garcon":travel,"approche_sonneur":result})
					check(story._current_choices.size()==1+int(result=="attente"),"Question exclusive")
					if result=="attente":
						story.select_choice(0)
						check(prose().contains("demain, ça fera trois jours"),"Réponse de Constance")
					story.select_choice(0)
					check(story.get_current_scene_id()==("i4_garcon" if travel=="voyage" else "i4_bilan"),"Suite du clocher")
	DirAccess.remove_absolute(session.file_path)

func prose() -> String:
	return layout._current_page.get_bound_arguments()[0]

func start(state: Dictionary, id: String, values: Dictionary) -> void:
	var data := state.duplicate(true)
	data.vars.merge(values,true)
	data.scene = id
	story.restore(data)

func choose(index: int, face: int) -> void:
	story.select_choice(index)
	if face:
		var die = story.session.get_child(-1)
		check(die.breakdown.contains("+") and die.stage.get_children().any(func(node): return node is Label and node.visible and node.text=="Seuil %d   ·   %s"%[die.roll.difficulty,die.breakdown]),"Seuil et bonus avant le lancer")
		var target := 2
		while target<20 and not die.succeeds(target,die.bonus,die.roll.difficulty):
			target += 1
		check(die.stage.get_node("Target").text.contains(str(target)),"Minimum réel avant le jet")
		await die.landed(face)
		if die.success: check(not die.fate.visible,"Pas de Destin après réussite")
		if die.keep.visible: die.keep.pressed.emit()

func test_winch(state: Dictionary) -> void:
	state.scene = "i4_chaine"
	state.vars.pensee_cordon = "mains"
	story.restore(state)
	var machine = spread.winch
	var folio: int = story.session.first_spread
	for stage in 3:
		if stage==1:
			story.restore(story.session._snapshot().duplicate(true))
		check(story.session.first_spread==folio,"Même double page pendant les trois tractions")
		await get_tree().process_frame
		check(machine.visible and machine.step==stage and not spread._arrow.visible,"Treuil, cran "+str(stage))
		await snap("traction"+str(stage))
		if stage==1:
			var key := InputEventKey.new()
			key.keycode = KEY_ENTER
			key.pressed = true
			layout._unhandled_input(key)
		else:
			var press := InputEventMouseButton.new()
			press.button_index = MOUSE_BUTTON_LEFT
			press.position = Vector2(377,221)
			press.pressed = true
			machine._gui_input(press)
			var drag := InputEventMouseMotion.new()
			if stage==0:
				drag.position = press.position+Vector2.DOWN*23
				machine._gui_input(drag)
				press.pressed = false
				machine._gui_input(press)
				await get_tree().create_timer(.25).timeout
				check(machine.lift==0. and story.get_current_scene_id()=="i4_chaine","Traction incomplète")
				press.pressed = true
				machine._gui_input(press)
			if graphical and stage==0:
				drag.position = press.position+Vector2.DOWN*51
				machine._gui_input(drag)
				await snap("traction_milieu")
			drag.position = press.position+Vector2.DOWN*112
			machine._gui_input(drag)
		await get_tree().create_timer(.75).timeout
	check(story.get_current_scene_id()=="i4_portes" and not machine.visible,"Trois tractions avant la lumière")
	await snap("traction3")
	story.session.sound.stop()

func _ready() -> void:
	game = load("res://scenes/story/game_demo.tscn").instantiate()
	add_child(game)
	story = game._narrative
	story.session.preview = true
	layout = game._book._layout
	layout._page_flip.enabled = false
	spread = layout._spread
	var states: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	if not graphical or "--treuil" in OS.get_cmdline_user_args():
		await test_winch(states.i4_choix.duplicate(true))
		if graphical:
			print("Treuil, erreurs ",failures)
			get_tree().quit(failures)
			return
	var sample: Dictionary = states.i4_choix.duplicate(true)
	sample.vars.merge({"choix_garcon":"voyage","rencontre_garcon":1,"date_convocation":1,"refus_garcon":1,"courrier_examine":1},true)
	var extra: Dictionary = states.i2_grilles.duplicate(true)
	extra.scene="i2_abandon_loups"
	states[extra.scene]=extra
	add_variants(states)
	for vision in [0,1]:
		for refusal in [0,1]:
			var decision: Dictionary = states.i4_choix.duplicate(true)
			decision.vars.merge({"chaines_vues":vision,"refus_garcon":refusal,"choix_garcon":"voyage","registre":1,"fiole_ysilde":1},true)
			states["decision_%d_%d" % [vision,refusal]] = decision
	var menu = story.session.menu
	menu.config_path = "user://read_%d.cfg" % Time.get_ticks_usec()
	menu.reading_size = 0
	layout.set_reading_size(0)
	for size in 3:
		if size:
			story.restore(states.i1_arrivee.duplicate(true))
			var before: Dictionary = story.vars.duplicate(true)
			var number: int = layout._number
			story.session.preview = false
			menu.size_button.pressed.emit()
			story.session.preview = true
			var saved := ConfigFile.new()
			check(saved.load(menu.config_path)==OK and saved.get_value("display","reading_size")==size,"Option persistante")
			check(layout._number==number and story.get_current_scene_id()=="i1_arrivee" and before==story.vars,"Même passage")
		check(spread.reading_size==size,"Option appliquée")
		await journal(sample,size)
		var broken := 0
		var dialogue := 0
		var count := 0
		var extras := 0
		var resized := false
		for state in states.values():
			var id: String = state.scene
			var page: Dictionary = StoryLoader.get_scene(id)
			if page.has("end") or page.has("advancement") or page.has("combat") or page.has("atlas"): continue
			if graphical and "--coupures" in OS.get_cmdline_user_args() and id not in ["i1_derniere","i1_lest","i2_talons","i2_grille_lavoir","i2_refus_veyr","i4_bilan","i4_pari"]: continue
			if graphical and id not in ["i1_lise","i1_arrivee","i3_sept","i2_matin_trois","i1_reveil_cloches","i4_carnet","p_choix","i4_choix","i4_chaine","i4_maillon","i4_barre","i1_derniere","i1_lest","i2_grille_lavoir","i2_refus_veyr","i2_talons","i4_bilan","i4_pari"]: continue
			story.restore(state.duplicate(true))
			var expected: int = 0 if story._in_continue_mode else story._current_choices.size()
			var source: String = layout._current_page.get_bound_arguments()[0]
			if id == "i1_derniere":
				check(source.contains("moulin") == not bool(state.vars.get("moulin_visite",0)),"Dernière visite du moulin")
			var printed := ""
			for part in 6:
				await get_tree().process_frame
				await get_tree().process_frame
				count += 1
				var key := "%d %s %d" % [size,id,part]
				for col in [spread._left,spread._body]:
					if not col.visible: continue
					var used: int = col.get_content_height()
					printed += col.get_parsed_text()
					check(used <= col.size.y+1,key+" overflow "+str(used)+" / "+str(col.size.y))
					if used<120 and not (spread._plate.visible and col==spread._left):
						print("SHORT ",key," ",col.name," ",used," ",col.get_parsed_text().left(28))
					check(used>=90,key+" page presque vide")
				if id=="i1_signet" and spread.continuation.is_empty():
					check(spread.compare_ink,"Les deux graphies sont visibles "+key)
					if spread.comparison_center.x < 800:
						check(spread._left.position.y + spread._left.get_content_height() < spread.comparison_center.y-40,"Place des deux t "+key)
				if id=="i1_derniere" and str(state.vars.get("peage",0))=="libre" and state.vars.get("exercice_colin",0)==1 and state.vars.get("soir_annonce",0)==1:
					check(spread._left.get_parsed_text().contains("la place qu’elle vous a gardée.") and not spread._body.visible and spread._choices.get_child_count()==2,"Berthe et les deux choix en regard")
				if spread._left.visible and spread._body.visible:
					var left: String = spread._left.get_parsed_text().strip_edges()
					var right: String = spread._body.get_parsed_text().strip_edges()
					if size==0 and id in ["i1_derniere","i1_lest","i1_constance_aldren","i2_talons","i2_grille_lavoir","i2_refus_veyr"]:
						for fragment in ["qu’elle vous a","le jour de","ce que je me dis.","les mêmes mots, la même","retrouvé ma fille."]:
							check(not left.ends_with(fragment),key+" coupure "+fragment)
					if left.rfind("«")>left.rfind("»") or (left.ends_with("»") and not right.is_empty() and right[0]!=right[0].to_upper()):
						dialogue += 1
					elif not left.is_empty() and not right.is_empty() and (not left[-1] in ".!?…»" or right[0]!=right[0].to_upper()):
						broken += 1
				if not spread.is_linear:
					check(spread._choices.size.y<=spread._actions.size.y+1,key+" choices "+str(spread._choices.size.y)+" / "+str(spread._actions.size.y))
					for button in spread._choices.get_children():
						var hint := button.get_node_or_null("Hint") as Label
						if hint:
							check(hint.get_rect().end.y<=button.size.y and hint.get_line_count()<=hint.get_visible_line_count(),key+" indice "+hint.text)
				if spread._plate.visible:
					check(part==0 and spread._plate.size.x>=300,key+" plate")
				if spread.decision_pending:
					await snap("maillon_"+str(size)+"_"+str(state.vars.get("chaines_vues",0))+"_"+str(state.vars.get("refus_garcon",0)))
				else:
					await snap(id+"_"+str(size)+"_"+str(part))
				if spread.decision_pending:
					check(spread._plate.visible and spread._arrow.visible and not spread._actions.visible,key+" maillon")
					spread._arrow.pressed.emit()
					await get_tree().process_frame
					await get_tree().process_frame
					check(not spread._body.visible and not spread._left.visible and spread._plate.visible and spread._actions.visible,key+" choix seuls")
					check(spread._choices.size.y<=spread._actions.size.y+1,key+" décisions coupées")
					await snap("decision_"+str(size)+"_"+str(state.vars.get("chaines_vues",0))+"_"+str(state.vars.get("refus_garcon",0)))
				if spread.continuation.is_empty():
					check(spread._choices.get_child_count()==expected,key+" missing choices")
					check(words(source)==words(printed) or (page.get("heading","")!="" and words(source.substr(1))==words(printed)),key+" texte modifié "+printed.left(24))
					break
				check(part<5 and spread.is_linear,key+" continuation")
				extras += 1
				var rest: String = spread.continuation
				spread._arrow.pressed.emit()
				if not resized:
					await get_tree().process_frame
					var number: int = layout._number
					var before: Dictionary = story.vars.duplicate(true)
					for level in [(size+1)%3,size]:
						layout.set_reading_size(level)
						await get_tree().process_frame
						check(layout._number==number and before==story.vars and story.get_current_scene_id()==id,key+" reprise sans rejouer")
						check(layout._current_page.get_bound_arguments()[0]==rest,key+" reprise à la suite")
					resized = true
		print("Size ",size," spreads ",count," extra ",extras," phrases ",broken," répliques ",dialogue)
	if not graphical: await play_checkpoints(states)
	DirAccess.remove_absolute(menu.config_path)
	print("Reading errors ",failures)
	get_tree().quit(int(failures>0))
