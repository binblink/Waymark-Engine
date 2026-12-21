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
	build.allocations[0][1] += build.remaining()
	story.session.preview = true
	story._on_created(build.character("Aloïs"))
	story.vars.merge({"ennemi":"goblin","adversaire":"Gobelin","lieu":"cave"},true)
	story._play_scene("test_combat_duel")
	skip_intro(panel)
	var arena = panel.hunter
	arena.choose("Attaque")
	arena.die.hide()
	arena.apply(1)
	await get_tree().create_timer(0.86).timeout
	if "--capture" in OS.get_cmdline_user_args():
		get_viewport().get_texture().get_image().save_png("res://.godot/strike_preview.png")
	await get_tree().create_timer(0.19).timeout
	assert(arena.lost_hp > 0)
	assert(panel._player._hp == story.vars.pv)
	panel._delay.kill()
	arena.action = "Fuite"
	arena.apply(20)
	await get_tree().create_timer(1.1).timeout
	var spread = book._layout._spread
	assert(book.visible and not panel.visible)
	assert(spread._stains.severity > 0 and spread._body.get_parsed_text().contains("couru"))
	story.select_choice(0)
	assert(story.get_current_scene_id() == "karn_route")
	assert(spread._stains.severity == 0.0)
	story._play_scene("test_combat_duel")
	skip_intro(panel)
	arena = panel.hunter
	arena.duel.hero.pv = 1
	arena.action = "Ennemi"
	arena.apply(20)
	await get_tree().create_timer(1.6).timeout
	if "--capture" in OS.get_cmdline_user_args():
		spread._stains.set_wounds(0.85)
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
	arena.duel.foe.pv = 1
	arena.action = "Attaque"
	arena.apply(20)
	await get_tree().create_timer(1.6).timeout
	assert(book.visible and not panel.visible and spread._stains.severity == 0.0)
	story.select_choice(0)
	assert(game._end_screen.visible)
	game._end_screen.hide()
	story._play_scene("test_combat_duel")
	skip_intro(panel)
	arena = panel.hunter
	arena.choose("Corrompre")
	await get_tree().create_timer(1.1).timeout
	assert(book.visible and not panel.visible and spread._stains.severity == 0.0)
	assert(spread._body.get_parsed_text().contains("acheté"))
	assert(story.vars.couronnes == 30)
	story.select_choice(0)
	assert(game._end_screen.visible)
	print("Journal OK")
	get_tree().quit()
