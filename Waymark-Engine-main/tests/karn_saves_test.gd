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
	build.allocations[0][1] += build.remaining()
	story._on_created(build.character("Luc"))
	session.replace_auto.pressed.emit()
	check(story.get_current_scene_id()=="p_route" and story.vars.nom=="Luc","Nouvelle partie confirmée")
	check(FileAccess.get_file_as_string(session.file_path)==manual,"Manuelle après nouvelle partie")
	var auto_before := FileAccess.get_file_as_string(session._path("auto"))
	session.preview = true
	story.select_choice(0)
	check(FileAccess.get_file_as_string(session._path("auto"))==auto_before,"Aperçu isolé")
	for slot in ["manual","choice","auto"]:
		DirAccess.remove_absolute(session._path(slot))
	game.queue_free()
	await get_tree().process_frame
	print("Sauvegardes de Karn, erreurs ",failures)
	get_tree().quit(int(failures > 0))
