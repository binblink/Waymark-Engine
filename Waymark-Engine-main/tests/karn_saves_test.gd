extends Node

var failures := 0

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(message)

func capture(page: String) -> void:
	if DisplayServer.get_name() != "headless":
		await get_tree().create_timer(0.28).timeout
		await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("res://.godot/lecture_"+page+".png")

func _ready() -> void:
	if DisplayServer.get_name() == "headless":
		get_window().size = Vector2i(1280,720)
	var game = load("res://scenes/story/game_demo.tscn").instantiate()
	add_child(game)
	var story = game._narrative
	var session = story.session
	session.file_path = "user://test_slots_%d.json" % Time.get_ticks_usec()
	game._book._layout._page_flip.enabled = false
	var states = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	if OS.get_cmdline_user_args().has("replay") or OS.get_cmdline_user_args().has("resume"):
		session.file_path = "user://replay_karn.json"
		if OS.get_cmdline_user_args().has("resume"):
			check(session._load_save("manual"),"Reprise du parcours")
			check(story.vars.pv==22 and story.vars.potions==0 and game._book._layout._number==24,"PV, potion et numéro après relance")
			print("Reprise après fermeture ",story.get_current_scene_id()," ",game._book._layout._number," erreurs ",failures)
		else:
			var start: Dictionary = states.i1_marche.duplicate(true)
			start.scene = "i1_barriere"
			start.spread = 22
			start.vars.pv = 7
			start.vars.potions = 1
			story.restore(start)
			session._show_sheet()
			session.sheet.drink()
			session.sheet.close()
			check(game._book._layout._number==22,"Potion sur la même page")
			story._play_scene("i1_bandits")
			var duel = game._combat_panel.hunter
			duel.duel.resolve("Fuite",20)
			duel.leave(duel.duel.destination)
			await get_tree().process_frame
			check(game._book._layout._number==23,"Carnet du duel")
			story.select_choice(0)
			check(game._book._layout._number==24 and session._save(),"Sauvegarde après duel")
			print("Parcours potion et duel ",story.get_current_scene_id()," ",game._book._layout._number," erreurs ",failures)
		get_tree().quit(failures)
		return
	await test_numbers(game,states.i1_marche)
	await test_wounds(game,states.i1_marche)
	story.restore(states.i1_marche.duplicate(true))
	session._save()
	story.restore(states.i4_choix.duplicate(true))
	var protected_auto := FileAccess.get_file_as_string(session._path("auto"))
	session.menu.pages.enabled = false
	session._open()
	session.menu._switch("load")
	session.slots.manual.pressed.emit()
	check(session.menu.screen=="confirm_load" and "Chapitre IV" in session.menu.message.text,"Avertissement avant retour au marché")
	if session.menu.screen=="confirm_load":
		await capture("confirmation_chargement")
		session.close_menu.pressed.emit()
		check(session.menu.screen=="load" and FileAccess.get_file_as_string(session._path("auto"))==protected_auto,"Annuler conserve la partie du clocher")
		session.slots.manual.pressed.emit()
		session.menu.controls.confirm_load[0].pressed.emit()
	check(session.slot_data("auto").scene=="i1_marche","Remplacement confirmé")
	DirAccess.remove_absolute(session.file_path)
	session.menu.pages.enabled = true
	story.restore(states.i2_trois.duplicate(true))
	var pause = session.menu
	pause.pages.duration = 0.2
	pause.config_path = session.file_path + ".cfg"
	session.shortcut.pressed.emit()
	check(pause.visible and session.manual.visible,"Ouverture du menu")
	check(pause.chapter.text=="Chapitre II","Chapitre du menu")
	await capture("pause")
	session.manual.pressed.emit()
	session.manual.pressed.emit()
	check(pause.screen=="save","Confirmation avant remplacement manuel")
	pause.back()
	pause.pages.cancel()
	pause._switch("audio")
	pause.levels.master.value = 72
	pause.levels.music.value = 46
	pause.levels.sound.value = 86
	await capture("audio")
	if pause.config.get_value("audio","mute",false):
		pause.mute.pressed.emit()
	pause.mute.pressed.emit()
	check(session.music.volume_linear==0 and session.sound.volume_linear==0,"Coupure du son")
	pause.mute.pressed.emit()
	check(session.music.volume_linear>0 and session.sound.volume_linear>session.music.volume_linear,"Volumes distincts")
	var previous: bool = pause.reduced
	pause.effects.pressed.emit()
	var prefs := ConfigFile.new()
	check(prefs.load(pause.config_path)==OK and prefs.get_value("display","reduced_effects")==(not previous),"Réduction des effets persistante")
	pause.effects.pressed.emit()
	check(prefs.load(pause.config_path)==OK and prefs.get_value("audio","master")==72,"Conservation des réglages")
	DirAccess.remove_absolute(pause.config_path)
	pause.back()
	pause.pages.cancel()
	pause._switch("quit")
	check(session.close_menu.has_focus(),"Quitter demande confirmation")
	pause.back()
	pause.back()
	check(not session.blocked(),"Retour à la lecture")
	session.open_load()
	session.slots.manual.pressed.emit()
	check(not session.blocked() and story.get_current_scene_id()=="i2_trois","Chargement manuel depuis le menu")
	var manual := FileAccess.get_file_as_string(session.file_path)
	story.select_choice(0)
	story.select_choice(0)
	check(story.get_current_scene_id() == "i2_avance","Choix du contrat")
	var original: Dictionary = story.vars.duplicate(true)
	var choice := FileAccess.get_file_as_string(session._path("choice"))
	story.select_choice(1)
	story.select_choice(1)
	check(story.vars.lettre_eleonore == 0,"Lettre rendue")
	story.select_choice(0)
	story.select_choice(0)
	var ending = game._end_screen
	check(ending.visible and ending.back.visible and ending.load_button.visible,"Actions de fin")
	await capture("fin_karn")
	ending.load_button.pressed.emit()
	check(session.menu.visible and not session.manual.visible,"Charger sans sauvegarder la fin")
	check(session.layer > ending.layer,"Chargement devant l’écran de fin")
	await capture("chargement_karn")
	session.menu.hide()
	check(FileAccess.get_file_as_string(session.file_path) == manual,"Manuelle intacte")
	check(FileAccess.get_file_as_string(session._path("choice")) == choice,"Décision intacte")
	ending._restart_button.pressed.emit()
	await capture("creation_karn")
	check(not session.has_custom_profile() and not story._creator.custom_unlocked,"Pas de bonus après abandon")
	var creator = story._creator
	creator.hunter.text = "Aloïs"
	check(creator.build.index==creator.build.HUNTER,"Chasseur unique par défaut")
	creator.turn(1)
	check(creator.build.index==creator.build.HUNTER,"Profil libre verrouillé")
	var primary: Dictionary = creator.build.character("Aloïs")
	check(primary.force==5 and primary.agilite==5 and primary.perception==5 and primary.intelligence==3 and primary.eloquence==4,"Caractéristiques du chasseur")
	check(primary.pv==35 and primary.armure=="Armure légère" and primary.arme=="Épée" and primary.talent=="Instinct" and primary.accessoire=="","Équipement du chasseur")
	for i in [creator.build.HUNTER]:
		creator.build.index = i
		creator.refresh()
		creator.build.change(0,-1)
		check(creator.build.remaining()==0 and not creator.sign_button.disabled,"Profil prêt à signer")
		check(not creator.reset_button.visible and not creator.rows[0][3].visible,"Profil fixe")
		await capture("profil_"+str(i))
		await get_tree().process_frame
		check(creator.memory.position.y+creator.memory.size.y < 734 and creator.style.position.y+creator.style.size.y <= creator.memory.position.y,"Souvenir lisible "+str(i))
	creator.build.index = creator.build.HUNTER
	creator.refresh()
	var before := FileAccess.get_file_as_string(session._path("auto"))
	story._on_created(original.duplicate(true))
	check(session.menu.visible and session.replace_auto.visible,"Confirmation avant écrasement")
	await capture("confirmation_karn")
	session.close_menu.pressed.emit()
	check(story._creator != null and FileAccess.get_file_as_string(session._path("auto")) == before,"Annulation sans perte")
	session.resume_auto()
	check(story.get_current_scene_id()=="i2_releve" and not story._creator,"Charger au démarrage")
	story.select_choice(0)
	ending.back.pressed.emit()
	check(not ending.visible and story.get_current_scene_id()=="i2_avance" and story.vars==original,"Retour complet au choix")
	story.select_choice(0)
	story.select_choice(1)
	check(story.get_current_scene_id()=="i2_retour" and story.vars.lettre_eleonore==1,"Changer de décision")
	check(session._load_save() and story.get_current_scene_id()=="i2_trois","Ancienne sauvegarde manuelle")
	check(session._load_save("choice") and story.get_current_scene_id()=="i2_avance","Emplacement de décision")
	story.restart()
	var build = preload("res://scripts/modules/hunter_build.gd").new()
	story._on_created(build.character("Luc"))
	session.replace_auto.pressed.emit()
	check(story.get_current_scene_id()=="p_route" and story.vars.nom=="Luc","Nouvelle partie confirmée")
	check(FileAccess.get_file_as_string(session.file_path)==manual,"Manuelle après nouvelle partie")
	var auto_before := FileAccess.get_file_as_string(session._path("auto"))
	session.preview = true
	story.select_choice(0)
	check(FileAccess.get_file_as_string(session._path("auto"))==auto_before,"Aperçu isolé")
	var ending_data := {"type":"victory","complete_adventure":true}
	session.record_completion(ending_data)
	check(not session.has_custom_profile(),"Aperçu sans déblocage")
	session.preview = false
	for kind in ["chapter","death"]:
		session.record_completion({"type":kind,"complete_adventure":true})
	session.record_completion({"type":"victory"})
	check(not session.has_custom_profile(),"Extrait, mort et victoire intermédiaire")
	var threshold: Dictionary = states.i4_seuil.duplicate(true)
	threshold.vars.merge({"pv":18,"potions":2,"fiole_ysilde":0,"fiole_refusee":1},true)
	story.restore(threshold)
	await capture("risque_neutre")
	var initial: Dictionary = story.vars.duplicate(true)
	story.select_choice(0)
	var panel = game._combat_panel
	for attempt in 2:
		var arena = panel.hunter
		if panel.presenting:
			panel._entrance.kill()
			panel._finish_intro()
		if panel._delay: panel._delay.kill()
		panel.intro.hide()
		check(story.vars==initial and arena.duel.turn==1,"PV et équipement en début de tentative")
		arena.duel.resolve("Potion",1)
		arena.duel.hero.pv = 0
		arena.end_duel()
		arena.effects.skip()
		var spread = game._book._layout._spread
		check(game._book.visible and not panel.visible and spread.continuation.is_empty(),"Dernière page du Sonneur")
		var prose: String = spread._left.get_parsed_text()+spread._body.get_parsed_text()
		check(prose.contains("souffle pour répondre") and not prose.contains("plume"),"Mort racontée sans journal")
		story.select_choice(0)
		check(panel.visible and arena.buttons.get_child_count()==4,"Revanche, deux sauvegardes et recommencement")
		if attempt == 1: await capture("i4_defaite")
		arena.buttons.get_child(attempt).pressed.emit()
	check(story.get_current_scene_id()=="i4_seuil" and not panel.visible and game._book.visible,"Retour avant le duel mortel")
	check(story.vars.size()==initial.size() and not session.has_custom_profile(),"Inventaire restauré sans déblocage")
	for key in initial:
		check(story.vars.get(key)==initial[key],"Reprise au seuil, %s attendu %s, obtenu %s" % [key,initial[key],story.vars.get(key)])
	check(FileAccess.get_file_as_string(session.file_path)==manual,"Manuelle intacte après la mort")
	# Finish an actual adventure from the tower, then resume the final page.
	story.restore(states.i4_choix.duplicate(true))
	var tower_number: int = game._book._layout._number
	var tower: Dictionary = story.vars.duplicate(true)
	var layout = game._book._layout
	var auto_number: int = session.slot_data("auto").spread
	layout._spread._arrow.pressed.emit()
	check(layout._number == auto_number+1 and session._snapshot().spread==auto_number,"Sauvegarde depuis la seconde page")
	check(session._load_save("auto") and layout._number==auto_number and layout._spread.decision_pending,"Reprise au début du passage")
	var tower_choice := FileAccess.get_file_as_string(session._path("choice"))
	for page in 32:
		if story.get_current_scene_id()=="i4_route":
			break
		story.select_choice(0)
	check(story.get_current_scene_id()=="i4_route" and not session.ledger.visible,"Épilogue avant le déblocage")
	check(not session.has_custom_profile() and FileAccess.get_file_as_string(session._path("choice"))==tower_choice,"Décision intacte pendant l’épilogue")
	check(session._load_save("auto") and story.get_current_scene_id()=="i4_route","Reprise automatique à la dernière page")
	story.select_choice(0)
	check(ending.visible and ending.back.visible and session.has_custom_profile(),"Fin complète et profil libre")
	check(ending.archive.text.contains("Le poids de la vérité") and ending.names.text.contains("Germain"),"Carnet final")
	await capture("verite_carnet")
	check(ending.memories.get_line_count()<=ending.memories.get_visible_line_count(),"Trois choix visibles")
	ending.back.pressed.emit()
	check(game._book._layout._number==tower_number,"Numéro au retour au choix")
	check(story.get_current_scene_id()=="i4_choix" and session.ledger.visible,"Retour avant l’engagement")
	for key in tower:
		check(story.vars.get(key)==tower[key],"Avant le rite, restauration de "+key)
	check(not story.vars.has("fin_karn") and not story.vars.has("contrat_rempli"),"Pas de solde ni d’engagement après retour")
	check(FileAccess.get_file_as_string(session.file_path)==manual,"Manuelle intacte après l’épilogue")
	for slot in ["manual","choice","auto"]:
		DirAccess.remove_absolute(session._path(slot))
	story.restart()
	check(story._creator.custom_unlocked,"Bonus indépendant des sauvegardes")
	var custom = story._creator
	custom.pages.enabled = false
	custom.turn(1)
	check(custom.build.index==custom.build.CUSTOM,"Accès au profil libre après une fin complète")
	custom.refresh()
	check(custom.build.remaining()==17 and custom.reset_button.visible,"Profil libre disponible")
	for stat in [0,1]:
		for i in 7:
			custom.adjust(stat,1)
	custom.adjust(2,3)
	var old: Dictionary = custom.build.character("Aloïs")
	check(old.force==8 and old.agilite==8,"Profil libre valide")
	old.force = 10
	old.agilite = 10
	old.palier = 2
	var progress = preload("res://scenes/book/chapter_progress.gd").new()
	progress.chapter = 3
	progress.data = old
	add_child(progress)
	progress.adjust(0,1)
	progress.adjust(2,1)
	progress.adjust(2,1)
	progress.adjust(3,1)
	check(progress.remaining==0 and progress.additions==[0,0,1,1,0],"Ancien profil aux deux plafonds")
	progress.queue_free()
	DirAccess.remove_absolute(session.unlock_path())
	game.queue_free()
	await get_tree().process_frame
	print("Sauvegardes de Karn, erreurs ",failures)
	get_tree().quit(int(failures > 0))

func test_numbers(game,fixture: Dictionary) -> void:
	var story = game._narrative
	var session = story.session
	var layout = game._book._layout
	var state := fixture.duplicate(true)
	state.erase("spread")
	story.restore(state)
	check(layout._number==1,"Ancienne sauvegarde")
	state.scene = "p_titre"
	state.spread = 11
	story.restore(state)
	story._play_scene("i1_barriere")
	story.vars.pv = 7
	story.vars.potions = 1
	session._show_sheet()
	await capture("fiche_neutre")
	session.sheet.drink()
	session.sheet.close()
	check(layout._number==12 and session.slot_data("auto").spread==12 and story.vars.pv==22,"Potion sans page en plus")
	session._save()
	story._play_scene("i1_marche")
	check(session._load_save() and layout._number==12,"Charger dans le livre")
	story._play_scene("i1_palier")
	await capture("palier_neutre")
	story._progress.adjust(0,1)
	story._progress.adjust(2,1)
	story._progress.submit()
	check(layout._number==13 and session.slot_data("chapter1").scene=="p_titre","Palier et reprise du chapitre achevé")
	check(session._load_save("chapter1") and layout._number==11,"Chapitre I")
	check(session.menu._chapter("p_seuil")=="Chapitre I" and session.menu._chapter("i3_matin_karn")=="Chapitre IV","Limites des chapitres")
	for slot in ["chapter1","auto","manual"]:
		DirAccess.remove_absolute(session._path(slot))

func test_wounds(game,fixture: Dictionary) -> void:
	var story = game._narrative
	var panel = game._combat_panel
	var state := fixture.duplicate(true)
	state.scene = "i1_barriere"
	state.vars.pv = 8
	state.vars.potions = 1
	story.restore(state)
	story.session._save()
	await get_tree().process_frame
	var choices = game._book._layout._spread._choices
	var found := false
	for button in choices.get_children():
		if button.has_node("Hint") and button.get_node("Hint").text.contains("défaite mortelle"):
			found = true
	check(found,"Avertissement avant de dégainer")
	await capture("blessure")
	for id in ["i1_bandits","i2_pillards","i2_meute","i2_garde_veyr","i2_patrouille","i3_garde_route","i3_garde_foret","i3_chasseuse"]:
		story.vars.pv = 8
		story.vars.potions = 1
		var number: int = game._book._layout._number
		story._play_scene(id)
		var arena = panel.hunter
		if panel.presenting:
			panel._entrance.kill()
			panel._finish_intro()
		if panel._delay: panel._delay.kill()
		arena.duel.resolve("Potion",0)
		check(arena.duel.lethal() and story.vars.pv==23,"Seuil fixé avant la potion "+id)
		story.vars.pv = 0
		arena.end_duel()
		arena.effects.skip()
		var spread = game._book._layout._spread
		check(game._book._layout._number==number+1,"Numéro après duel")
		check(game._book.visible and not panel.visible and spread._left.get_parsed_text().contains(arena.duel.config.death_text.get_slice("\n",0)),"Mort "+id)
		story.select_choice(0)
		check(panel.visible and arena.buttons.get_child_count()==4,"Actions de mort "+id)
		arena.buttons.get_child(0).pressed.emit()
		check(story.vars.pv==8 and story.vars.potions==1,"Nouvel essai "+id)
		panel.hide_combat()
		await get_tree().process_frame
	var builder = preload("res://scripts/modules/hunter_build.gd").new()
	for index in builder.CUSTOM:
		builder.index = index
		var legacy: Dictionary = builder.character("Ancien")
		var snapshot := fixture.duplicate(true)
		snapshot.vars.merge(legacy,true)
		story.restore(snapshot)
		story.session._save()
		check(story.session._load_save() and story.vars.profil==legacy.profil and story.vars.arme==legacy.arme and story.vars.talent==legacy.talent and story.vars.force==legacy.force,"Ancien profil "+legacy.profil)
	DirAccess.remove_absolute(story.session.file_path)
