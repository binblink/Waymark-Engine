extends CanvasLayer

var story: NarrativeController
var options: Dictionary
var preview := false
var music := AudioStreamPlayer.new()
var sound := AudioStreamPlayer.new()
var menu := Window.new()
var info := RichTextLabel.new()
var file_path: String
var reading := false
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
	menu.size = Vector2i(460,380)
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
		_button(box,"Sauvegarder",_save)
		_button(box,"Charger",_load_save)
	_button(box,"Reprendre",menu.hide)


func _button(box: Control, title: String, action: Callable) -> void:
	var button := Button.new()
	button.text = title
	box.add_child(button)
	button.pressed.connect(action)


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
	info.text = options.get("title","") + "\n\n"
	for item in options.get("attributes",[]):
		var value = story.vars.get(item.id,0)
		if item.kind == "Objet" and value == 0:
			continue
		info.text += "%s    %s\n" % [item.label,value]
	menu.popup_centered()


func enter(scene: Dictionary) -> void:
	reading = not scene.has("combat") and not scene.has("end")
	if sheet:
		sheet.close()
	ledger.visible = reading and options.get("character_creation",false) and story.vars.has("profil")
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
	if reading and scene.id != StoryLoader.get_start_scene() and not preview and options.get("saves",false) and options.get("autosave",false):
		_save()


func _play(player: AudioStreamPlayer, path: String) -> void:
	player.stop()
	if path != "" and ResourceLoader.exists(path,"AudioStream"):
		player.stream = load(path) as AudioStream
		if player.stream:
			player.play()


func _save() -> void:
	var data := {"scene":story.get_current_scene_id(),"vars":story.vars,"flags":story.flags}
	var temp := file_path + ".tmp"
	var file := FileAccess.open(temp, FileAccess.WRITE)
	if file:
		var raw := JSON.stringify(data)
		file.store_string(raw)
		file.close()
		if FileAccess.get_file_as_string(temp) == raw and DirAccess.rename_absolute(temp,file_path) == OK:
			info.text = "Partie sauvegardée."
			return
	info.text = "Impossible de sauvegarder."


func _load_save() -> bool:
	if FileAccess.file_exists(file_path):
		var data = JSON.parse_string(FileAccess.get_file_as_string(file_path))
		if data is Dictionary and data.get("scene") is String:
			data.scene = options.get("scene_aliases", {}).get(data.scene, data.scene)
		if data is Dictionary and data.get("scene") is String and StoryLoader.has_scene(data.scene) and data.get("vars") is Dictionary and data.get("flags") is Dictionary:
			menu.hide()
			story.restore(data)
			return true
	info.text = "Aucune sauvegarde compatible."
	return false
