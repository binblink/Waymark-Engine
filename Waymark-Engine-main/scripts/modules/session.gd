extends CanvasLayer

const KarnMenu := preload("res://scenes/book/karn_menu.gd")

var story: NarrativeController
var options: Dictionary
var preview := false
var music := AudioStreamPlayer.new()
var sound := AudioStreamPlayer.new()
var menu := Window.new()
var info := RichTextLabel.new()
var file_path: String
var reading := false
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
	menu.visible = false
	menu.title = settings.get("title","Waymark")
	menu.size = Vector2i(480,420)
	menu.transient = true
	menu.exclusive = true
	menu.close_requested.connect(menu.hide)
	add_child(menu)
	var box := VBoxContainer.new()
	if settings.get("journal") == "karn":
		menu.borderless = true
		menu.wrap_controls = false
		var paper := Panel.new()
		menu.add_child(paper)
		paper.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		paper.add_theme_stylebox_override("panel",KarnMenu.frame())
		box.add_theme_constant_override("separation",10)
		info.add_theme_font_override("normal_font",KarnMenu.TITLE)
		info.add_theme_font_size_override("normal_font_size",28)
		info.add_theme_color_override("default_color",KarnMenu.PAPER)
		info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		info.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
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
	if options.get("journal") == "karn":
		KarnMenu.decorate(button)
	box.add_child(button)
	button.pressed.connect(action)
	return button


func blocked() -> bool:
	return menu.visible or sheet != null


func _update_ledger() -> void:
	var v := story.vars
	ledger.text = "Fiche  [I]     ·     %d / %d PV     ·     %d couronnes" % [v.pv,v.pv_max,v.couronnes]


func _show_sheet() -> void:
	if blocked() or not ledger.visible or not story._pending_roll.is_empty() or story._validation_dialog.visible:
		return
	sheet = preload("res://scenes/book/hunter_sheet.gd").new()
	sheet.data = story.vars
	sheet.quests = options.get("quest_items",{})
	if options.get("journal") == "karn":
		sheet.notes = preload("res://scripts/modules/karn_journal.gd").entries(story.vars,story.get_current_scene_id())
	sheet.healed.connect(_update_ledger)
	sheet.healed.connect(story.refresh_reading)
	sheet.closed.connect(func(): sheet = null)
	add_child(sheet)


func _input(event: InputEvent) -> void:
	if menu.visible and event.is_action_pressed("ui_cancel"):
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
	if event.is_action_pressed("ui_cancel") and shortcut.visible and not menu.visible:
		_open()
		get_viewport().set_input_as_handled()


func _open() -> void:
	if not reading or not story._pending_roll.is_empty() or story._validation_dialog.visible:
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
		story._start_character(data)
		return
	pending_creation = data.duplicate(true)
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
	menu.hide()
	story._start_character(data)


func reset_run() -> void:
	checkpoint = {}
	reading = false
	menu.hide()


func has_saves() -> bool:
	if not preview:
		for slot in slots:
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

func record_completion(ending: Dictionary) -> void:
	if preview or not options.get("character_creation",false) or not ending.get("complete_adventure",false):
		return
	if ending.get("type","") in ["death","chapter"] or has_custom_profile():
		return
	var config := ConfigFile.new()
	config.set_value("profiles","custom",true)
	if config.save(unlock_path()) != OK:
		push_error("Impossible d’enregistrer le déblocage du profil libre.")

func enter(scene: Dictionary) -> void:
	reading = not scene.has("combat") and not scene.has("end")
	if sheet:
		sheet.close()
	ledger.visible = reading and not scene.get("epilogue",false) and options.get("character_creation",false) and story.vars.has("profil")
	if ledger.visible:
		story.vars.potions = clampi(story.vars.get("potions",0),0,3)
		_update_ledger()
	shortcut.visible = reading and (options.get("saves",false) or not options.get("attributes",[]).is_empty())
	var track := str(scene.get("music",options.get("music","")))
	if current_track != track:
		current_track = track
		_play(music,track)
	var cue: String = scene.get("sound",options.get("sound",""))
	if cue != "" or not reading or not options.get("finish_cues",false):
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


func _play(player: AudioStreamPlayer, path: String) -> void:
	player.stop()
	if path != "" and ResourceLoader.exists(path,"AudioStream"):
		player.stream = load(path) as AudioStream
		if player.stream:
			player.play()


func _path(slot: String) -> String:
	return file_path if slot == "manual" else file_path.get_basename()+"_"+slot+".json"


func _snapshot() -> Dictionary:
	return {"scene":story.get_current_scene_id(),"vars":story.vars,"flags":story.flags}


func _save(slot := "manual") -> void:
	var data := _snapshot()
	# Preserve the matching decision even when another run replaces the choice slot.
	if not checkpoint.is_empty() and checkpoint.scene != data.scene:
		data["checkpoint"] = checkpoint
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
			return
	info.text = "Impossible de sauvegarder."
	if slot != "manual":
		push_warning("Impossible de sauvegarder dans " + path)


func _valid(data: Variant) -> bool:
	return data is Dictionary and data.get("scene") is String and StoryLoader.has_scene(data.scene) and data.get("vars") is Dictionary and data.get("flags") is Dictionary


func _load_save(slot := "manual") -> bool:
	var path := _path(slot)
	if FileAccess.file_exists(path):
		var data = JSON.parse_string(FileAccess.get_file_as_string(path))
		if data is Dictionary and data.get("scene") is String:
			data.scene = options.get("scene_aliases", {}).get(data.scene, data.scene)
		if _valid(data):
			menu.hide()
			checkpoint = data.checkpoint if _valid(data.get("checkpoint")) else {}
			story.restore(data)
			return true
	info.text = "Aucune sauvegarde compatible."
	return false
