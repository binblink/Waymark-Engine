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

func _ready() -> void:
	game = load("res://scenes/story/game_demo.tscn").instantiate()
	add_child(game)
	story = game._narrative
	story.session.preview = true
	layout = game._book._layout
	layout._page_flip.enabled = false
	spread = layout._spread
	var states: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	var sample: Dictionary = states.i4_choix.duplicate(true)
	sample.vars.merge({"choix_garcon":"voyage","rencontre_garcon":1,"date_convocation":1,"refus_garcon":1,"courrier_examine":1},true)
	var extra: Dictionary = states.i2_grilles.duplicate(true)
	extra.scene="i2_abandon_loups"
	states[extra.scene]=extra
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
		var count := 0
		var extras := 0
		var resized := false
		for state in states.values():
			var id: String = state.scene
			var page: Dictionary = StoryLoader.get_scene(id)
			if page.has("end") or page.has("advancement") or page.has("combat") or page.has("atlas"): continue
			if graphical and id not in ["i1_lise","i1_arrivee","i3_sept","i2_matin_trois","i1_reveil_cloches","i4_carnet","p_choix","i4_choix"]: continue
			story.restore(state.duplicate(true))
			var expected: int = story._current_choices.size()
			var source: String = layout._current_page.get_bound_arguments()[0]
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
				if not spread.is_linear:
					check(spread._choices.size.y<=spread._actions.size.y+1,key+" choices "+str(spread._choices.size.y)+" / "+str(spread._actions.size.y))
					for button in spread._choices.get_children():
						var hint := button.get_node_or_null("Hint") as Label
						if hint:
							check(hint.get_rect().end.y<=button.size.y and hint.get_line_count()<=hint.get_visible_line_count(),key+" indice "+hint.text)
				if spread._plate.visible:
					check(part==0 and spread._plate.size.x>=300,key+" plate")
				await snap(id+"_"+str(size)+"_"+str(part))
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
		print("Size ",size," spreads ",count," extra ",extras)
	DirAccess.remove_absolute(menu.config_path)
	print("Reading errors ",failures)
	get_tree().quit(int(failures>0))
