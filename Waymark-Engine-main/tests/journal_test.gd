extends Node

func skip_intro(panel) -> void:
	if panel.presenting:
		panel._entrance.kill()
		panel._finish_intro()
	panel.intro.hide()


func _ready() -> void:
	var game = load("res://scenes/story/game_demo.tscn").instantiate()
	add_child(game)
	var story = game._narrative
	var panel = game._combat_panel
	var book = game._book
	var build = load("res://scripts/modules/hunter_build.gd").new()
	story.session.preview = true
	story._on_created(build.character("Aloïs"))
	story.vars.merge({"ennemi":"goblin","adversaire":"Gobelin","lieu":"cave"},true)
	story._play_scene("test_combat_duel")
	skip_intro(panel)
	var arena = panel.hunter
	arena.choose("Attaque")
	assert(arena.die.visible)
	arena.apply(1)
	assert(not arena.die.visible and not panel.intro.visible)
	await get_tree().create_timer(0.86).timeout
	if "--capture" in OS.get_cmdline_user_args():
		var frame = get_viewport().get_texture().get_image()
		frame.resize(960,540,Image.INTERPOLATE_LANCZOS)
		frame.save_png("res://.godot/strike_preview.png")
	# Wait for both swings and the delay before the counter lands.
	await get_tree().create_timer(0.78).timeout
	assert(arena.headline.text == "Riposte adverse" and arena.info.text.contains("1 naturel"))
	assert(arena.lost_hp > 0)
	assert(panel._player._hp == story.vars.pv)
	panel._delay.kill()
	arena.action = "Fuite"
	arena.apply(20)
	await get_tree().create_timer(1.35).timeout
	var spread = book._layout._spread
	assert(book.visible and not panel.visible)
	assert(spread._stains.severity > 0 and spread._body.get_parsed_text().contains("couru"))
	story.select_choice(0)
	assert(story.get_current_scene_id() == "karn_route")
	assert(spread._stains.severity == 0.0 and spread._body.rotation == 0.0)
	story._play_scene("test_combat_duel")
	skip_intro(panel)
	arena = panel.hunter
	arena.duel.foe.force = 60
	arena.clear()
	arena.action = "Ennemi"
	arena.apply(20)
	await get_tree().create_timer(1.6).timeout
	if "--capture" in OS.get_cmdline_user_args():
		assert(spread._stains.severity >= 0.55)
		await RenderingServer.frame_post_draw
		var picture = get_viewport().get_texture().get_image()
		picture.resize(960,540,Image.INTERPOLATE_LANCZOS)
		picture.save_png("res://.godot/journal_preview.png")
	assert(book.visible and not panel.visible and spread._body.get_parsed_text().contains("plume"))
	story.select_choice(0)
	assert(panel.visible and not book.visible)
	arena.retry()
	skip_intro(panel)
	assert(arena.lost_hp == 0)
	arena.duel.hero.force = 45
	arena.choose("Esquive")
	assert(arena.die.visible)
	arena.apply(20)
	assert(not arena.die.visible and not panel.intro.visible)
	await get_tree().create_timer(2.1).timeout
	assert(arena.finishing_move == "riposte" and arena.duel.foe.pv == 0)
	assert(panel._enemy._scratch.critical)
	if "--capture" in OS.get_cmdline_user_args():
		var critical = get_viewport().get_texture().get_image()
		critical.resize(960,540,Image.INTERPOLATE_LANCZOS)
		critical.save_png("res://.godot/critical_preview.png")
	await get_tree().create_timer(1.6).timeout
	assert(book.visible and not panel.visible and spread._stains.severity == 0.0)
	assert(spread._body.get_parsed_text().contains("en retour"))
	story.select_choice(0)
	assert(game._end_screen.visible)
	game._end_screen.hide()
	story._play_scene("test_combat_duel")
	skip_intro(panel)
	arena = panel.hunter
	arena.choose("Corrompre")
	await get_tree().create_timer(1.35).timeout
	assert(book.visible and not panel.visible and spread._stains.severity == 0.0)
	assert(spread._body.get_parsed_text().contains("acheté"))
	assert(story.vars.couronnes == 30)
	story.select_choice(0)
	assert(game._end_screen.visible)
	game._end_screen.hide()
	story.vars.merge(build.character("Aloïs"),true)
	story._play_scene("p_duel")
	skip_intro(panel)
	arena = panel.hunter
	arena.effects.skip()
	assert(arena.tip.visible and arena.duel.heavy)
	arena.choose("Défense")
	panel._delay.kill()
	arena.action = "Ennemi"
	arena.replies = 0
	arena.apply(15)
	if DisplayServer.get_name()=="headless":
		assert(panel._player._hp==30 and panel._enemy._hp==28)
	await get_tree().create_timer(2.8).timeout
	assert(arena.duel.turn == 2 and arena.tip.visible and arena.tip.text.contains("50") and arena.info.text.contains("Ouverture"))
	assert(panel._player._hp == 30 and panel._enemy._hp == 23)
	assert(arena.last.contains("Riposte"))
	arena.action = "Ennemi"
	arena.replies = 1
	arena.duel.heavy = true
	arena.advance()
	assert(not arena.duel.heavy and arena.replies == 0)
	print("Journal OK")
	get_tree().quit()
