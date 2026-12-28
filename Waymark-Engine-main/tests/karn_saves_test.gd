extends Node

var failures := 0

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(message)

func capture(page: String) -> void:
	if DisplayServer.get_name() != "headless":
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
	story.restore(states.i2_trois.duplicate(true))
	session._save()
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
	await capture("chargement_karn")
	session.menu.hide()
	check(FileAccess.get_file_as_string(session.file_path) == manual,"Manuelle intacte")
	check(FileAccess.get_file_as_string(session._path("choice")) == choice,"Décision intacte")
	ending._restart_button.pressed.emit()
	await capture("creation_karn")
	check(not session.has_custom_profile() and not story._creator.custom_unlocked,"Pas de bonus après abandon")
	var creator = story._creator
	creator.hunter.text = "Aloïs"
	for i in creator.build.CUSTOM:
		creator.build.index = i
		creator.refresh()
		creator.build.change(0,-1)
		check(creator.build.remaining()==0 and not creator.sign_button.disabled,"Profil prêt à signer")
		check(not creator.reset_button.visible and not creator.rows[0][3].visible,"Profil fixe")
		await capture("profil_"+str(i))
		await get_tree().process_frame
		check(creator.memory.position.y+creator.memory.size.y < 734 and creator.style.position.y+creator.style.size.y <= creator.memory.position.y,"Souvenir lisible "+str(i))
	creator.build.index = 0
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
	session.record_completion(ending_data)
	check(session.has_custom_profile(),"Fin complète")
	for slot in ["manual","choice","auto"]:
		DirAccess.remove_absolute(session._path(slot))
	story.restart()
	check(story._creator.custom_unlocked,"Bonus indépendant des sauvegardes")
	var custom = story._creator
	custom.build.index = custom.build.CUSTOM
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
