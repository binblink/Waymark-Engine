extends Node

var session
var failures := 0

func check(ok: bool,reason: String) -> void:
	if not ok:
		push_error(reason)
		failures += 1

func settle() -> void:
	while session.busy:
		await get_tree().process_frame

func capture(id: String) -> void:
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("res://.godot/lecture_"+id+".png")

func escape() -> void:
	var event := InputEventKey.new()
	event.keycode = KEY_ESCAPE
	event.pressed = true
	get_viewport().push_input(event)
	event.pressed = false
	get_viewport().push_input(event)

func _ready() -> void:
	var game = load("res://scenes/story/main.tscn").instantiate()
	add_child(game)
	var story = game._narrative
	session = story.session
	session.file_path = "user://test_title_%d.json" % Time.get_ticks_usec()
	var screen = session.title_screen
	screen.present()
	await settle()
	check(screen.visible and not screen.resume.visible and not screen.load_slot.visible,"Sans partie")
	await capture("titre")
	screen.choices[3].pressed.emit()
	await settle()
	check(session.menu.visible and session.menu.screen=="options","Options du titre")
	if DisplayServer.get_name() != "headless":
		session.menu.config_path = session.file_path+".cfg"
		session.menu.display.pressed.emit()
		await get_tree().create_timer(.35).timeout
		check(session.menu._is_fullscreen(),"Plein écran")
		session.menu.display.pressed.emit()
		await get_tree().create_timer(.35).timeout
		check(not session.menu._is_fullscreen(),"Fenêtré")
		DirAccess.remove_absolute(session.menu.config_path)
	session.menu.back()
	await settle()
	check(screen.visible and not session.menu.visible,"Retour des options")

	screen.start.pressed.emit()
	check(session.busy,"Transition vers le contrat")
	await settle()
	check(not screen.visible and story._creator != null,"Création")
	story._creator.completed.emit(story._creator.build.character("Aloïs"))
	await settle()
	check(session.reading and session.has_auto(),"Prologue")
	var first = story.get_current_scene_id()
	session._save()
	session.shortcut.pressed.emit()
	await get_tree().create_timer(.25).timeout
	await capture("pause_titre")
	session.menu.controls.home[4].pressed.emit()
	check(session.menu.screen=="title","Retour au titre proposé")
	session.menu.pages.cancel()
	check("Votre partie est enregistrée" in session.menu.message.text,"Retour au titre après sauvegarde")
	session.menu.controls.title[0].pressed.emit()
	await settle()
	check(screen.visible and screen.resume.visible and screen.load_slot.visible,"Reprise disponible")
	await capture("continuer")
	screen.resume.pressed.emit()
	await get_tree().create_timer(.34).timeout
	await capture("fondu")
	await settle()
	check(not screen.visible and story.get_current_scene_id()==first and story.vars.nom=="Aloïs","Continuer")
	var states = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	story.restore(states.i4_choix.duplicate(true))
	session.return_to_title()
	await settle()
	screen.load_slot.pressed.emit()
	await settle()
	check(session.menu.visible and session.menu.screen=="load","Choix de la sauvegarde")
	session.menu.pages.enabled = false
	session.slots.manual.pressed.emit()
	check(session.menu.screen=="confirm_load" and session.slot_data("auto").scene=="i4_choix","Confirmation depuis le titre")
	session.menu.back()
	check(session.menu.screen=="load" and session.slot_data("auto").scene=="i4_choix","Annulation depuis le titre")
	session.slots.manual.pressed.emit()
	session.menu.controls.confirm_load[0].pressed.emit()
	await settle()
	check(not session.blocked() and story.get_current_scene_id()==first and story.vars.nom=="Aloïs","Charger")
	var threshold: Dictionary = states.i4_seuil.duplicate(true)
	threshold.vars.merge({"pv":18,"potions":2,"fiole_ysilde":0,"fiole_refusee":1},true)
	story.restore(threshold)
	story.select_choice(0)
	var panel = game._combat_panel
	escape()
	check(get_tree().paused and session.menu.visible,"Pause du duel pendant l’entrée")
	check(session.menu.chapter.text=="Chapitre IV","Chapitre du combat")
	var intro_time: float = panel._entrance.get_total_elapsed_time() if panel.presenting else 0.
	check(not session.manual.visible and not session.menu.controls.home[2].visible and not session._save(),"Aucun enregistrement pendant le duel")
	await get_tree().create_timer(.3).timeout
	if DisplayServer.get_name() != "headless":
		check(panel.presenting and panel._entrance.get_total_elapsed_time()==intro_time,"Animation du combat suspendue")
	await capture("pause_duel")
	session.menu.controls.home[3].pressed.emit()
	check(session.menu.screen=="options","Options pendant le duel")
	session.menu.controls.options[0].pressed.emit()
	escape()
	check(session.menu.screen=="options","Retour aux options")
	escape()
	escape()
	check(not get_tree().paused and panel.visible,"Reprise du duel")
	escape()
	session.menu.controls.home[4].pressed.emit()
	check("précède" in session.menu.message.text,"Avertissement avant de quitter le duel")
	session.menu.controls.title[0].pressed.emit()
	await settle()
	check(not get_tree().paused and not panel.visible and not panel.hunter and screen.visible,"Sortie du duel")
	screen.resume.pressed.emit()
	await settle()
	check(story.get_current_scene_id()=="i4_seuil","Retour à la page avant combat")
	story.restore(states.i4_choix.duplicate(true))
	for step in 32:
		if game._end_screen.visible:
			break
		story.select_choice(0)
	check(game._end_screen.visible and game._end_screen.main_button.visible,"Fin dans le grimoire")
	await get_tree().create_timer(.4).timeout
	await capture("fin_titre")
	game._end_screen.main_button.pressed.emit()
	await settle()
	check(screen.visible and not game._end_screen.visible,"Retour au titre depuis la fin")
	var demo_game = load("res://Demo_Karn.tscn").instantiate()
	add_child(demo_game)
	var full_path = session.file_path
	game = demo_game
	story = game._narrative
	session = story.session
	check(session.demo and session.file_path.ends_with("_demo.json"),"Mode de démonstration isolé")
	session.file_path = full_path.get_basename()+"_demo.json"
	await settle()
	session.title_screen.hide()
	story.restore(states.i1_reveil_cloches.duplicate(true))
	var seen = session.endings_seen()
	story.select_choice(0)
	await settle()
	check(game._end_screen.visible and story._progress == null and game._end_screen._eyebrow_label.text=="FIN DE LA DÉMO","Fin de démo sans palier")
	check(session.endings_seen()==seen and session.slot_data("auto").scene=="i1_reveil_cloches","Arrêt sans déblocage, reprise avant la fin")
	DirAccess.remove_absolute(session._path("auto"))
	session.file_path = full_path
	DirAccess.remove_absolute(session.unlock_path())
	for slot in ["auto","manual","choice"]:
		DirAccess.remove_absolute(session._path(slot))
	print("Menu principal, erreurs ",failures)
	get_tree().quit(int(failures>0))
