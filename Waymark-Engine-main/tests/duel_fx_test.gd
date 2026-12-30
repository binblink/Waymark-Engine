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

func check_colors(warning: bool) -> void:
	var gold := []
	for item in arena.buttons.get_children():
		if item.kind==DuelButton.Kind.GOLD:
			gold.append(item.text)
	check(gold==(["Défense","Esquive  +4"] if warning else ["Attaque"]),"Priorités pendant l’assaut")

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
		arena.duel.foe.pv = 0
		arena.end_duel()
		check(not fx.finishing and not panel.visible,"Page immédiate")
		get_tree().quit(failures)
		return
	var menu = story.session.menu
	menu.reduced = false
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
				check(panel._player._hp==31 and panel._enemy._hp==22,"Garde avant riposte")
				await snap("guard")
				await measure("guard",1.12)
				check(panel._enemy._hp==17,"Riposte")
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
	check(not fx.finishing and not fx.print_layer.visible and fx.shield==0. and story.vars.pv==35,"Revanche")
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
