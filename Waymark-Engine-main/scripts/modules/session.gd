extends CanvasLayer

var story: NarrativeController
var options: Dictionary
var preview := false
var music := AudioStreamPlayer.new()
var sound := AudioStreamPlayer.new()
var menu
var folio_menu := false
var info := RichTextLabel.new()
var file_path: String
var reading := false
var first_spread := 1
var restored_spread := 1
var chapter_start := {}
const STARTS := ["p_titre","i2_matin_trois","i3_aube","i3_matin_karn"]

func restore_reading(data: Dictionary) -> void:
	restored_spread = maxi(1,int(data.get("spread",1)))
	chapter_start = data.get("chapter_start",{}).duplicate(true)

func finish_chapter(chapter: int) -> void:
	if preview or not options.get("saves",false) or not _valid(chapter_start): return
	if chapter_start.scene == STARTS[chapter-1]:
		_write_slot("chapter%d" % chapter,chapter_start)

var manual: Button
var slots := {}
var checkpoint := {}
var close_menu: Button
var replace_auto: Button
var pending_creation := {}
var current_track := ""
var shortcut := Button.new()
var ledger := Button.new()
var sheet
const Journal = preload("res://scripts/modules/karn_journal.gd")
var journal_section := Journal.PEOPLE
var journal_read := {}
var title_screen
var curtain: ColorRect
var busy := false
var duel_paused := false
var demo := OS.has_feature("karn_demo") or "--demo" in OS.get_cmdline_user_args()


func setup(controller: NarrativeController, view: Book, settings: Dictionary, testing: bool) -> void:
	story = controller
	options = settings
	preview = testing
	preload("res://scripts/modules/theme_catalog.gd").apply(view,settings)
	add_child(music)
	add_child(sound)
	music.finished.connect(music.play.bind(0.0))
	music.volume_db = linear_to_db(float(settings.get("volume",0.65)))
	sound.volume_db = music.volume_db
	file_path = "user://waymark_%s.json" % str(settings.get("save_id","main")).validate_filename()
	if demo: file_path = file_path.get_basename()+"_demo.json"
	layer = 50
	add_child(shortcut)
	shortcut.text = "Menu  ·  Échap"
	shortcut.pressed.connect(_open)
	add_child(ledger)
	ledger.hide()
	ledger.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	ledger.grow_horizontal = Control.GROW_DIRECTION_BOTH
	ledger.grow_vertical = Control.GROW_DIRECTION_BEGIN
	ledger.offset_top = -45
	ledger.offset_bottom = -7
	ledger.add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	ledger.add_theme_font_size_override("font_size",21)
	ledger.add_theme_color_override("font_color",Color("f4d49b"))
	var leather := StyleBoxFlat.new()
	leather.bg_color = Color("301c15")
	leather.border_color = Color("be925a")
	leather.set_border_width_all(2)
	leather.set_corner_radius_all(7)
	leather.content_margin_left = 18
	leather.content_margin_right = 18
	ledger.add_theme_stylebox_override("normal",leather)
	ledger.pressed.connect(_show_sheet)
	folio_menu = settings.get("journal") == "karn"
	if folio_menu:
		# Keep the shortcut and the load screen above EndScreen (layer 100).
		layer = 101
		process_mode = Node.PROCESS_MODE_ALWAYS
		info.hide()
		add_child(info)
		menu = preload("res://scenes/book/pause_book.gd").new()
		menu.session = self
		menu.hide()
		add_child(menu)
		if view._layout.has_method("set_reading_size"):
			menu.reading_size_changed.connect(view._layout.set_reading_size)
			view._layout.set_reading_size(menu.reading_size)
		return
	menu = Window.new()
	menu.visible = false
	menu.title = settings.get("title","Waymark")
	menu.size = Vector2i(480,420)
	menu.transient = true
	menu.exclusive = true
	menu.close_requested.connect(menu.hide)
	add_child(menu)
	var box := VBoxContainer.new()
	menu.add_child(box)
	box.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT,Control.PRESET_MODE_MINSIZE,16)
	info.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.add_child(info)
	if settings.get("saves",false) and not preview:
		manual = _button(box,"Sauvegarder manuellement",_save)
		slots["manual"] = _button(box,"Charger la sauvegarde manuelle",_load_save)
		if options.get("autosave",false):
			replace_auto = _button(box,"Remplacer et commencer",_confirm_creation)
			replace_auto.hide()
			slots["auto"] = _button(box,"Reprendre la sauvegarde automatique",_load_save.bind("auto"))
			slots["choice"] = _button(box,"Revenir au dernier choix de fin",_load_save.bind("choice"))
	close_menu = _button(box,"Reprendre",menu.hide)


func _button(box: Control, title: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = title
	box.add_child(button)
	button.pressed.connect(action)
	return button


func blocked() -> bool:
	return menu.visible or sheet != null or busy or (title_screen != null and title_screen.visible)


func _update_ledger() -> void:
	var v := story.vars
	ledger.text = "Fiche  [I]     ·     %d / %d PV     ·     %s" % [v.pv,v.pv_max,EffectRunner.purse(v.couronnes)]
	if folio_menu and story.get_current_scene_id() in ["p_pli","p_memoire"] and journal_read.is_empty():
		ledger.text += "     ·     Dans le carnet, la plume signale une note à lire."
		if ledger.get_combined_minimum_size().x > get_viewport().get_visible_rect().size.x - 24:
			ledger.text = "Fiche  [I]     ·     La plume signale une note à lire dans le carnet."


func _show_sheet() -> void:
	if blocked() or not ledger.visible or not story._pending_roll.is_empty() or story._validation_dialog.visible:
		return
	sheet = preload("res://scenes/book/hunter_sheet.gd").new()
	sheet.data = story.vars
	sheet.quests = options.get("quest_items",{})
	if options.get("journal") == "karn":
		sheet.notes = Journal.entries(story.vars,story.get_current_scene_id())
		sheet.section = journal_section
		sheet.reading_size = menu.reading_size
		sheet.read_notes = journal_read
		sheet.section_changed.connect(func(index): journal_section = index)
		sheet.note_read.connect(_save_reading)
	sheet.healed.connect(_update_ledger)
	sheet.healed.connect(story.refresh_reading)
	sheet.closed.connect(func(): sheet = null)
	add_child(sheet)


func _input(event: InputEvent) -> void:
	if busy:
		get_viewport().set_input_as_handled()
		return
	if title_screen and title_screen.visible and not menu.visible and event.is_action_pressed("ui_cancel"):
		menu.open_book("quit")
		get_viewport().set_input_as_handled()
		return
	if menu.visible and event.is_action_pressed("ui_cancel"):
		if folio_menu:
			menu.back()
		else:
			menu.hide()
		get_viewport().set_input_as_handled()
		return
	var toggle: bool = event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_I
	if sheet and (toggle or event.is_action_pressed("ui_cancel")):
		sheet.close()
		get_viewport().set_input_as_handled()
		return
	if toggle and ledger.visible and not blocked():
		_show_sheet()
		get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("ui_cancel") and in_duel() and not menu.visible:
		if story._combat_panel._page.visible:
			return
		var die = story._combat_panel.hunter.die
		if die.holding:
			die.prepare(false)
		duel_paused = true
		get_tree().paused = true
		menu.open_book("home")
		get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("ui_cancel") and shortcut.visible and not menu.visible:
		_open()
		get_viewport().set_input_as_handled()


func in_duel() -> bool:
	return folio_menu and story._combat_panel.visible and story._combat_panel.hunter != null

func resume_duel() -> void:
	if duel_paused:
		duel_paused = false
		get_tree().paused = false

func _open() -> void:
	if blocked() or not story._pending_roll.is_empty() or story._validation_dialog.visible:
		return
	if folio_menu:
		menu.open_book("home")
		return
	if not reading:
		return
	info.text = options.get("title","")
	for item in options.get("attributes",[]):
		var value = story.vars.get(item.id,0)
		if item.kind == "Objet" and value == 0:
			continue
		info.text += "\n%s    %s" % [item.label,value]
	_show_menu(true)


func _show_menu(allow_save: bool) -> void:
	pending_creation.clear()
	if folio_menu:
		menu.open_book("home" if allow_save else "load")
		return
	if replace_auto:
		replace_auto.hide()
	if manual:
		manual.visible = allow_save
	for slot in slots:
		slots[slot].show()
		slots[slot].disabled = not FileAccess.file_exists(_path(slot))
	close_menu.text = "Reprendre" if allow_save else "Retour"
	menu.popup_centered()


func open_load() -> void:
	info.text = "Charger une sauvegarde"
	_show_menu(false)


func has_auto() -> bool:
	return not preview and slots.has("auto") and FileAccess.file_exists(_path("auto"))


func resume_auto() -> void:
	if not _load_save("auto"):
		_show_menu(false)


func request_creation(data: Dictionary) -> void:
	if not has_auto():
		_begin_character(data)
		return
	pending_creation = data.duplicate(true)
	if folio_menu:
		menu.open_book("create")
		return
	manual.hide()
	for button in slots.values():
		button.hide()
	info.text = "Signer ce contrat remplacera votre sauvegarde automatique.\n\nVotre sauvegarde manuelle sera conservée."
	replace_auto.show()
	close_menu.text = "Annuler"
	menu.popup_centered()
	close_menu.grab_focus()


func _confirm_creation() -> void:
	if pending_creation.is_empty() or not menu.visible:
		return
	var data := pending_creation
	pending_creation = {}
	_begin_character(data)

func _begin_character(data: Dictionary) -> void:
	_change(func():
		menu.hide()
		story._start_character(data))


func reset_run() -> void:
	restored_spread = 1
	chapter_start = {}
	journal_read = {}
	journal_section = Journal.PEOPLE
	music.stop()
	sound.stop()
	current_track = ""
	resume_duel()
	checkpoint = {}
	reading = false
	menu.hide()


func has_saves() -> bool:
	if not preview:
		for slot in slots.keys()+["chapter1","chapter2","chapter3","chapter4"]:
			if FileAccess.file_exists(_path(slot)):
				return true
	return false


func can_return(ending: Dictionary) -> bool:
	return not checkpoint.is_empty() and ending.get("return_choice","") == checkpoint.scene


func return_to_choice() -> void:
	if not checkpoint.is_empty():
		story.restore(checkpoint.duplicate(true))


# Independent of the manual, automatic and ending-choice snapshots.
func unlock_path() -> String:
	return file_path.get_basename() + "_profiles.cfg"

func has_custom_profile() -> bool:
	var config := ConfigFile.new()
	return config.load(unlock_path()) == OK and config.get_value("profiles","custom",false) == true

func endings_seen() -> Array:
	var config := ConfigFile.new()
	if config.load(unlock_path()) != OK: return []
	return config.get_value("journal","endings",[])

func record_completion(ending: Dictionary) -> void:
	if preview or not options.get("character_creation",false): return
	var complete: bool = ending.get("complete_adventure",false) and ending.get("type","") not in ["death","chapter"]
	if not complete and story.get_current_scene_id()!="fin_cinquante": return
	var config := ConfigFile.new()
	config.load(unlock_path())
	if complete: config.set_value("profiles","custom",true)
	var seen: Array = config.get_value("journal","endings",[])
	if not ending.title in seen: seen.append(ending.title)
	config.set_value("journal","endings",seen)
	if config.save(unlock_path()) != OK:
		push_error("Impossible d’enregistrer la fin de l’aventure.")

func enter(scene: Dictionary) -> void:
	reading = not scene.has("combat") and not scene.has("end")
	if reading:
		if restored_spread > 0:
			first_spread = restored_spread
		elif int(scene.get("winch",0)) < 2:
			first_spread = story._book.next_spread()
		story._book.begin_scene(first_spread,restored_spread>0)
		restored_spread = 0
		if scene.id in STARTS:
			chapter_start = {}
			chapter_start = _snapshot().duplicate(true)
	if scene.has("end") and scene.end.get("complete_adventure",false):
		finish_chapter(4)
	if sheet:
		sheet.close()
	ledger.visible = reading and not scene.get("epilogue",false) and options.get("character_creation",false) and story.vars.has("profil")
	if ledger.visible:
		story.vars.potions = clampi(story.vars.get("potions",0),0,3)
		_update_ledger()
	shortcut.visible = (folio_menu and scene.has("end")) or reading and (options.get("saves",false) or not options.get("attributes",[]).is_empty())
	var track := str(scene.get("music",options.get("music","")))
	if folio_menu and scene.id.begins_with("p_") and scene.id not in ["p_seuil","p_titre"] and track.is_empty():
		track = options.get("prologue_rain","")
	if current_track != track:
		current_track = track
		_play(music,track)
	var cue: String = scene.get("sound",options.get("sound",""))
	if cue != "" or not reading or (not scene.has("winch") and scene.id!="i4_portes" and not options.get("finish_cues",false)):
		_play(sound,cue)
	if scene.get("ending_choice",false):
		checkpoint = _snapshot().duplicate(true)
	elif not scene.get("ending_path",false) and not scene.has("end"):
		checkpoint = {}
	if reading and not preview and options.get("saves",false) and options.get("autosave",false):
		if scene.get("ending_choice",false):
			_save("choice")
		if scene.id != StoryLoader.get_start_scene() or story.vars.has("profil"):
			_save("auto")


func ring_winch() -> void:
	# La résonance du dernier coup du prélude décroît sans autre frappe.
	sound.stream = preload("res://assets/karn/sons/entree_sonneur.wav")
	sound.play(preload("res://scenes/combat/bell_prelude.gd").TOLLS[-1]-.08)

func _play(player: AudioStreamPlayer, path: String) -> void:
	player.stop()
	if path != "" and ResourceLoader.exists(path,"AudioStream"):
		player.stream = load(path) as AudioStream
		if player.stream:
			player.play()


func _path(slot: String) -> String:
	return file_path if slot == "manual" else file_path.get_basename()+"_"+slot+".json"


func restore_journal(data: Dictionary) -> void:
	if options.get("journal") != "karn": return
	journal_read = {}
	if data.get("journal_read") is Dictionary:
		journal_read = data.journal_read.duplicate()
	else:
		# Only notes already available at the time of this legacy save count as read.
		for note in Journal.entries(data.vars,data.scene):
			journal_read[note.id] = Journal.revision(note)


func _save_reading() -> void:
	if reading and not preview and options.get("saves",false) and options.get("autosave",false):
		_save("auto")


func _snapshot() -> Dictionary:
	var snapshot := {"scene":story.get_current_scene_id(),"vars":story.vars,"flags":story.flags,"spread":first_spread}
	if not chapter_start.is_empty() and chapter_start.scene!=snapshot.scene:
		snapshot.chapter_start = chapter_start
	if options.get("journal") == "karn":
		snapshot.journal_read = journal_read.duplicate()
	return snapshot


func _save(slot := "manual") -> bool:
	if in_duel():
		return false
	var data := _snapshot()
	# Preserve the matching decision even when another run replaces the choice slot.
	if not checkpoint.is_empty() and checkpoint.scene != data.scene:
		data["checkpoint"] = checkpoint
	return _write_slot(slot,data)

func _write_slot(slot: String,data: Dictionary) -> bool:
	var path := _path(slot)
	var temp := path + ".tmp"
	var file := FileAccess.open(temp, FileAccess.WRITE)
	if file:
		var raw := JSON.stringify(data)
		file.store_string(raw)
		file.close()
		if FileAccess.get_file_as_string(temp) == raw and DirAccess.rename_absolute(temp,path) == OK:
			if slot == "manual":
				info.text = "Partie sauvegardée."
			if slots.has(slot):
				slots[slot].disabled = false
			return true
	info.text = "Impossible de sauvegarder."
	if slot != "manual":
		push_warning("Impossible de sauvegarder dans " + path)
	return false


func _valid(data: Variant) -> bool:
	return data is Dictionary and data.get("scene") is String and StoryLoader.has_scene(data.scene) and data.get("vars") is Dictionary and data.get("flags") is Dictionary


func slot_data(slot: String) -> Dictionary:
	var path := _path(slot)
	if FileAccess.file_exists(path):
		var data = JSON.parse_string(FileAccess.get_file_as_string(path))
		if data is Dictionary and data.get("scene") is String:
			data.scene = options.get("scene_aliases", {}).get(data.scene, data.scene)
		if _valid(data):
			return data
	return {}


func _load_save(slot := "manual") -> bool:
	var data := slot_data(slot)
	if not data.is_empty():
		if in_duel():
			story._combat_panel.hide_combat()
		menu.hide()
		checkpoint = data.checkpoint if _valid(data.get("checkpoint")) else {}
		story.restore(data)
		return true
	info.text = "Aucune sauvegarde compatible."
	return false

# The launcher owns the curtain. Standalone scenes and previews remain synchronous.
func setup_title() -> void:
	title_screen = preload("res://scenes/story/title_screen.gd").new()
	title_screen.session = self
	add_child(title_screen)
	move_child(title_screen,menu.get_index())
	menu.enable_title_return()
	story._end_screen.title_requested.connect(return_to_title)
	curtain = ColorRect.new()
	curtain.material = ShaderMaterial.new()
	curtain.material.shader = preload("res://scenes/story/curtain.gdshader")
	add_child(curtain)
	curtain.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	story.show_title()
	_change(Callable(),true)

func _change(action: Callable,opening := false,quick := false) -> void:
	if not title_screen:
		action.call()
		return
	if busy:
		return
	busy = true
	curtain.show()
	var material: ShaderMaterial = curtain.material
	var tween := create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	if not opening:
		material.set_shader_parameter("source",Vector2(.84,.59) if title_screen.visible and not menu.visible else Vector2(.5,.5))
		tween.tween_method(_shade,0.,1.,.14 if quick else .51)
		tween.tween_callback(action)
		tween.tween_interval(.02 if quick else .12)
	else:
		_shade(1.)
	tween.tween_callback(func(): material.set_shader_parameter("source",Vector2(.84,.59) if title_screen.visible else Vector2(.5,.5)))
	tween.tween_method(_shade,1.,0.,.22 if quick else .78)
	tween.tween_callback(func():
		curtain.hide()
		busy = false)

func _shade(amount: float) -> void:
	curtain.material.set_shader_parameter("amount",amount)

# When the prologue has its rain loop, use that same asset on the title.
func play_title_ambience() -> void:
	var rain: String = options.get("prologue_rain","")
	if rain != "":
		current_track = rain
		_play(music,rain)

func new_game() -> void:
	_change(func():
		music.stop()
		current_track = ""
		title_screen.hide()
		story.restart())

func return_to_title() -> void:
	_change(story.show_title)

func load_with_transition(slot: String) -> void:
	_change(func():
		if _load_save(slot):
			if title_screen:
				title_screen.hide()
		else:
			if not menu.visible:
				open_load()
			menu.notice.text = "Impossible de charger cette sauvegarde.")
