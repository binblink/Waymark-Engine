extends Node

const IDS := ["p_duel","i1_bandits","i2_pillards","i2_meute","i2_garde_veyr","i2_patrouille","i3_garde_route","i3_garde_foret","i3_chasseuse","i4_duel"]
var game
var panel
var story
var arena
var fx
var failures := 0
var mode := ""
var samples := {"guard":[],"pull":[]}

func check(ok: bool, label: String) -> void:
	if not ok:
		push_error(label)
		failures += 1

func snap(label: String) -> void:
	if not "--capture" in OS.get_cmdline_user_args(): return
	await RenderingServer.frame_post_draw
	var im := get_viewport().get_texture().get_image()
	im.resize(768,roundi(768.*im.get_height()/im.get_width()),Image.INTERPOLATE_LANCZOS)
	im.save_png("res://.godot/lecture_"+mode+label+".png")

func open(id: String, skip_intro := true) -> void:
	if panel.hunter: panel.hide_combat()
	story._journal_resume = Callable()
	story.vars.merge(preload("res://scripts/modules/hunter_build.gd").new().character("Aloïs"),true)
	story._play_scene(id)
	arena = panel.hunter
	fx = arena.effects
	if not skip_intro: return
	if panel.presenting: click()
	if panel._delay: panel._delay.kill()

func click() -> void:
	var mouse := InputEventMouseButton.new()
	mouse.button_index = MOUSE_BUTTON_LEFT
	mouse.pressed = true
	mouse.position = get_viewport().get_visible_rect().size*.5
	panel._input(mouse)

func check_colors(preparing: bool) -> void:
	var gold := []
	for item in arena.buttons.get_children():
		if item.kind==DuelButton.Kind.GOLD:
			gold.append(item.text)
	check(gold==([] if preparing else ["Attaque"]),"Couleur des actions pendant l’assaut")

func pause_resume() -> void:
	var event := InputEventAction.new()
	event.action = "ui_cancel"
	event.pressed = true
	story.session._input(event)
	check(get_tree().paused and story.session.menu.visible,"Pause du duel")
	story.session.menu.hide()
	check(not get_tree().paused,"Reprise du duel")

func special_rules() -> void:
	for id in ["i3_garde_route","i3_garde_foret","i3_chasseuse"]:
		open(id)
		fx.skip()
		arena.duel.heavy = false
		arena.duel.resolve("Attaque",2)
		arena.duel.resolve("Attaque",2)
		arena.menu()
		pause_resume()
		var expected: bool = id!="i3_chasseuse"
		check(arena.buttons.get_child(0).text.contains("−4")==expected and arena.duel.predictable("Attaque")==expected,id+" malus")
		if id=="i3_garde_route": await snap("marrek")
		arena.retry()
		check(arena.duel.streak==0,"Nouvel essai "+id)
	open("i4_duel")
	arena.duel.opening = false
	arena.duel.turn = 2
	arena.duel.prepare()
	arena.menu()
	await get_tree().create_timer(.5).timeout
	check(arena.toll.playing and arena.note.text.contains("quatrième main"),"Signal sonore et visuel")
	check_colors(true)
	await snap("main")
	pause_resume()
	check(arena.duel.hand_raised() and arena.duel.turn==2,"Reprise au deuxième assaut")
	arena.duel.resolve("Puissante",20)
	pause_resume()
	check(arena.duel.interrupted_turn==3,"Interruption conservée")
	check(arena.duel.rematch_bonus==0,"Premier essai sans bonus")
	arena.retry()
	check(arena.duel.turn==1 and not arena.duel.heavy and arena.duel.interrupted_turn==0,"Nouvel essai du Sonneur")
	if panel.presenting: click()
	if panel._delay: panel._delay.kill()
	arena.duel.opening = false
	arena.duel.turn = 3
	arena.duel.prepare()
	arena.duel.resolve("Esquive",20)
	arena.duel.turn = 4
	arena.duel.prepare()
	arena.duel.hero.pv = 11
	arena.sync()
	arena.menu()
	check_colors(true)
	check(arena.info.text.contains("Ouverture") and not arena.info.text.contains("+1"),"Ouverture sans rappel de revanche")
	check(panel._art.material.get_shader_parameter("wounded"),"Blessé sous un tiers")
	pause_resume()
	check(arena.duel.opportunity and arena.duel.rematch_bonus==1,"Ouverture après pause")
	await snap("ouverture")
	arena.duel.hero.pv = 12
	arena.sync()
	check(not panel._art.material.get_shader_parameter("wounded"),"Portrait après soin")

func _ready() -> void:
	game = load("res://scenes/story/game_demo.tscn").instantiate()
	add_child(game)
	story = game._narrative
	panel = game._combat_panel
	story.session.preview = true
	story._on_created(preload("res://scripts/modules/hunter_build.gd").new().character("Aloïs"))
	if DisplayServer.get_name()=="headless":
		open("p_duel")
		check(not fx.warning and arena.tip.visible,"Headless")
		check(arena.headline.text=="Attention !" and arena.buttons.get_child_count()>=4,"Alerte avec choix")
		check_colors(true)
		var button_y: float = arena.buttons.get_child(0).position.y
		fx._pulse_defenses(.05)
		for index in [2,3]:
			check(arena.buttons.get_child(index).modulate!=Color.WHITE,"Tutoriel du sanglier")
		arena.duel.heavy = false
		arena.menu()
		check_colors(false)
		arena.duel.turn = 2
		arena.menu()
		check(arena.tip.visible and arena.tip.text.contains("−4"),"Précision avant le deuxième choix")
		arena.duel.opportunity = true
		arena.menu()
		check(arena.info.text.contains("sans malus") and not arena.tip.text.contains("−4"),"Conseil adapté à l’ouverture")
		arena.duel.foe.pv = 1
		arena.duel.heavy = true
		arena.menu()
		fx._pulse_defenses(.05)
		check(arena.note.text == arena.duel.config.wounded_gesture and arena.buttons.get_child(2).modulate == Color.WHITE,"Second geste sans conseil lumineux")
		check(arena.buttons.get_child(0).position.y==button_y,"Boutons fixes après le conseil")
		open("i4_duel")
		arena.duel.opening = false
		for turn in [2,3,4]:
			arena.duel.turn = turn
			arena.duel.prepare()
			arena.menu()
			check_colors(turn!=4)
			fx._pulse_defenses(.05)
			for index in [2,3]:
				check(arena.buttons.get_child(index).modulate==Color.WHITE,"Aucune pulsation contre le Sonneur")
		arena.retry()
		arena.duel.opening = false
		arena.menu()
		check(arena.info.text.contains("rythme") and arena.info.text.contains("+1"),"Bonus au premier assaut")
		arena.duel.turn = 3
		arena.duel.prepare()
		arena.last = "Dernier coup"
		arena.menu()
		check(arena.info.text=="Dernier coup","Résultat préservé en revanche")
		for id in ["i4_duel","i3_garde_route","i1_bandits"]:
			open(id)
			panel._open_page(true)
			await get_tree().process_frame
			var page = panel._content
			check(page.get_parsed_text().contains("Ouverture") and page.get_content_height()<=page.size.y,"Règles "+id+" "+str(page.get_content_height()))
			panel._close_page()
		open("p_duel")
		arena.duel.foe.pv = 0
		arena.end_duel()
		check(not fx.finishing and not panel.visible,"Page immédiate")
		# Let the audio mixer release the interrupted bell before shutdown.
		await get_tree().create_timer(.2).timeout
		get_tree().quit(failures)
		return
	var menu = story.session.menu
	menu.reduced = false
	if "--charge" in OS.get_cmdline_user_args():
		get_window().size = Vector2i(1600,900)
		await get_tree().create_timer(.4).timeout
		open("p_duel")
		fx.skip()
		await snap("sanglier_alerte")
		arena.clear()
		arena.action = "Ennemi"
		arena.replies = 0
		arena.apply(16)
		await get_tree().create_timer(fx.SWING+.025).timeout
		await snap("sanglier_charge")
		get_tree().quit(failures)
		return
	for layout in ["window","full"]:
		mode = layout
		get_window().mode = Window.MODE_WINDOWED if mode=="window" else Window.MODE_FULLSCREEN
		if mode=="window": get_window().size = Vector2i(1050,760)
		await get_tree().create_timer(.4).timeout
		print(mode," ",get_viewport().get_visible_rect().size)
		if mode=="full":
			check(get_window().mode==Window.MODE_FULLSCREEN,"Plein écran réel")
		open("p_duel",false)
		check(panel.presenting and not panel.prelude.visible,"Entrée ordinaire du sanglier")
		for action in ["clic","Entrée","sortie","écho"]:
			open("i4_duel",false)
			check(panel.presenting and panel.prelude.visible and story.session.sound.playing,"Prélude du Sonneur "+action)
			match action:
				"clic": click()
				"Entrée":
					var accept := InputEventKey.new()
					accept.pressed = true
					accept.keycode = KEY_ENTER
					panel._input(accept)
				"sortie": panel.hide_combat()
				"écho":
					panel._entrance.kill()
					for instant in [1.45,2.95,4.30,6.30,7.65,9.85,10.95]:
						panel._bell_frame(instant)
						await snap("sonneur_"+str(instant))
					panel._finish_intro()
					panel.hide_combat()
			check(not panel.presenting and not panel.prelude.visible and not story.session.sound.playing,"Fin du prélude "+action)
		menu.reduced = true
		for id in ["i4_duel","p_duel"]:
			open(id,false)
			check(not panel.presenting and not panel.prelude.visible and not story.session.sound.playing,"Sans entrée "+id)
		menu.reduced = false
		await special_rules()
		for id in IDS:
			open(id)
			if id=="p_duel":
				await get_tree().create_timer(.44).timeout
				await snap("alert")
				check(fx.warning and fx.warning_duration==1.5 and arena.buttons.get_child_count()==0,"Bandeau")
				click()
				check(not fx.warning and arena.headline.text=="Attention !","Clic")
				check_colors(true)
				if mode=="full":
					await RenderingServer.frame_post_draw
					get_viewport().get_texture().get_image().save_png("res://.godot/attention.png")
				arena.duel.heavy = false
				arena.menu()
				check_colors(false)
				arena.duel.heavy = true
				arena.menu()
				arena.choose("Défense")
				panel._delay.kill()
				await get_tree().create_timer(.3).timeout
				await snap("shield")
				check(fx.shield==1. and fx.raised,"Bouclier levé")
				panel._open_page(false)
				var level: float = fx.shield
				await get_tree().process_frame
				check(level==fx.shield,"Journal")
				panel._close_page()
				arena.choose("Ennemi")
				check(arena.die.visible,"Dé adverse pendant le jet")
				arena.replies = 0
				arena.apply(16)
				check(not arena.die.visible,"Dé adverse retiré au choc")
				await measure("guard",.41)
				check(panel._player._hp==30 and panel._enemy._hp==28,"Garde avant riposte")
				await snap("guard")
				await measure("guard",1.12)
				check(panel._enemy._hp==23,"Riposte")
				if panel._delay: panel._delay.kill()
			else:
				fx.skip()
			if id in ["i2_meute","i2_garde_veyr","i4_duel"]:
				arena.clear()
				arena.duel.heavy = true
				arena.action = "Esquive" if id=="i2_garde_veyr" else "Ennemi"
				arena.replies = 0
				arena.apply(20 if arena.action=="Esquive" else 12)
				await get_tree().create_timer(.51 if arena.action=="Esquive" else .335).timeout
				await snap(id+"_mark")
				await get_tree().create_timer(1.37 if arena.action=="Esquive" else .5).timeout
				if panel._delay: panel._delay.kill()
			arena.clear()
			arena.duel.heavy = false
			arena.duel.foe.pv = 1
			arena.action = "Attaque"
			arena.apply(15)
			await get_tree().create_timer(.91).timeout
			check(fx.finishing,"Gravure "+id)
			check(not arena.die.visible and not panel.intro.visible,"Aucun dé dans la gravure "+id)
			if id=="p_duel":
				await snap("ink")
				get_tree().paused = true
				var stopped: float = fx.clock
				await get_tree().create_timer(.15,true).timeout
				check(stopped==fx.clock,"Suspension de la gravure")
				get_tree().paused = false
			await get_tree().create_timer(4.1).timeout
			await measure("pull",.65)
			if id=="p_duel": await snap("pull")
			await get_tree().create_timer(1.5).timeout
			check(not panel.visible and game._book.visible,"Page "+id)
			await snap(id)
			var plate = game._book._layout._spread._plate
			var mat: ShaderMaterial = plate.material
			check(mat.get_shader_parameter("enemy")==panel._art.material.get_shader_parameter("enemy_portrait"),"Portrait "+id)
			if id=="p_duel":
				open(id)
				fx.skip()
				arena.duel.foe.pv = 0
				arena.end_duel()
				click()
				check(not panel.visible and plate.material.shader==mat.shader and plate.material.get_shader_parameter("enemy")==mat.get_shader_parameter("enemy") and plate.modulate.a==1. and game._book.scale==Vector2.ONE,"Même page après saut")
		for phase in samples:
			var frames: Array = samples[phase]
			frames.sort()
			print(phase," n ",frames.size()," median ms ",frames[frames.size()/2]," p95 ",frames[int(frames.size()*.95)])
			frames.clear()
	open("p_duel")
	fx.skip()
	arena.duel.heavy = true
	fx.announce()
	check(fx.warning_duration==.9,"Annonce suivante")
	click()
	arena.duel.heavy = false
	arena.duel.foe.pv = 0
	arena.end_duel()
	var key := InputEventKey.new()
	key.pressed = true
	key.keycode = KEY_ENTER
	panel._input(key)
	check(not panel.visible and not fx.finishing,"Entrée")
	open("i4_duel")
	fx.skip()
	story.vars.pv = 0
	arena.end_duel()
	await get_tree().create_timer(8.3).timeout
	check(not panel.visible and not game._book._layout._spread._plate.visible,"Mort")
	await snap("mort")
	story.select_choice(0)
	arena.buttons.get_child(0).pressed.emit()
	check(not fx.finishing and not fx.print_layer.visible and fx.shield==0. and story.vars.pv==35 and arena.duel.rematch_bonus==1,"Revanche")
	menu.reduced = true
	open("p_duel")
	check(not panel.presenting and fx.warning,"Bandeau réduit")
	fx.skip()
	arena.duel.foe.pv = 0
	arena.end_duel()
	await get_tree().create_timer(.2).timeout
	check(game._book.scale==Vector2.ONE and not fx.print_layer.visible and not fx.visible,"Fondu simple")
	await get_tree().create_timer(.4).timeout
	check(not panel.visible,"Fin réduite")
	print("Effets, erreurs ",failures)
	get_tree().quit(failures)

func measure(phase: String, seconds: float) -> void:
	var last := Time.get_ticks_usec()
	var elapsed := 0.
	while elapsed<seconds:
		await get_tree().process_frame
		var now := Time.get_ticks_usec()
		samples[phase].append((now-last)/1000.)
		last = now
		elapsed += get_process_delta_time()
