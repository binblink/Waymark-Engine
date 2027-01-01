extends "res://scenes/book/hunter_book.gd"

const Style := preload("res://scenes/book/karn_menu.gd")
const SLOTS := {"manual":"Manuelle", "auto":"Automatique", "choice":"Dernier choix de fin"}
const LEVELS := {"master":"Volume général", "music":"Musique", "sound":"Bruitages"}
var session
var screen := ""
var entry := ""
var pending_slot := ""
var controls := {}
var heading: Label
var caption: Label
var chapter: Label
var hunter_name: Label
var message: Label
var notice: Label
var mute: Button
var display: Button
var effects: Button
const SIZES := ["Normale","Grande","Très grande"]
var reading_size := 0
var size_button: Button
signal reading_size_changed(index: int)
var reduced := false
var levels := {}
var config := ConfigFile.new()
var config_path: String
var entrance: Tween

func _ready() -> void:
	var shade := ColorRect.new()
	shade.color = Color("100b08ef")
	add_child(shade)
	shade.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	setup_book(preload("res://assets/karn/livre/village.png"))
	art.set_shader_parameter("ink_on_paper",true)
	var title := label(237,518,520,70,53,"Les Cloches de Karn")
	title.add_theme_font_override("font",Style.TITLE)
	title.add_theme_color_override("font_color",RED)
	_rule(497,607)
	chapter = label(250,629,494,41,27)
	hunter_name = label(250,665,494,50,31)
	hunter_name.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	hunter_name.clip_text = true
	caption = label(854,117,482,36,19)
	caption.add_theme_color_override("font_color",RED)
	heading = label(848,155,494,75,54)
	heading.add_theme_font_override("font",Style.TITLE)
	_rule(1095,248)
	message = label(887,292,416,178,28)
	message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	notice = label(862,685,466,59,22)
	notice.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	notice.add_theme_color_override("font_color",RED)
	_action("home",292,"Reprendre",hide,true)
	if session.options.get("saves",false) and not session.preview:
		session.manual = _action("home",366,"Sauvegarder",_request_save)
		_action("home",440,"Charger",_switch.bind("load"))
		for slot in SLOTS:
			if slot != "manual" and not session.options.get("autosave",false):
				continue
			var item := _action("load",265+session.slots.size()*84,SLOTS[slot],_load_slot.bind(slot))
			item.size.y = 78
			item.add_theme_font_size_override("font_size",23)
			session.slots[slot] = item
		_action("load",522,"Chapitres terminés",_switch.bind("chapters"))
		for i in 4:
			_action("chapters",269+78*i,"Chapitre "+["I","II","III","IV"][i],_load_slot.bind("chapter%d" % (i+1)))
		if session.slots.has("auto"):
			session.replace_auto = _action("create",516,"Remplacer et commencer",session._confirm_creation,true)
	_action("home",514,"Options",_switch.bind("options"))
	_action("home",588,"Quitter le jeu",_switch.bind("quit"))
	_action("confirm_load",508,"Charger",_confirm_load,true)
	_action("save",499,"Remplacer la sauvegarde",_save_manual,true)
	_action("quit",499,"Quitter le jeu",_quit,true)
	session.close_menu = _action("back",597,"Retour",back)
	_audio_setup()
	_style_shortcut()
	visibility_changed.connect(_visibility)

	_action("options",274,"Son",_switch.bind("audio"),true)
	display = _action("options",350,"",_toggle_display)
	effects = _action("options",426,"",_toggle_effects)
	size_button = _action("options",502,"",_cycle_size)
	reading_size = clampi(int(config.get_value("display","reading_size",0)),0,SIZES.size()-1)
	_size_caption()
	reduced = config.get_value("display","reduced_effects",false)
	_update_effects()
	if config.has_section_key("display","fullscreen"):
		_fullscreen(config.get_value("display","fullscreen"))

func enable_title_return() -> void:
	_action("home",0,"Menu principal",_switch.bind("title"))
	controls.home.insert(controls.home.size()-2,controls.home.pop_back())
	_action("title",499,"Menu principal",session.return_to_title,true)

func _is_fullscreen() -> bool:
	return get_window().mode in [Window.MODE_FULLSCREEN,Window.MODE_EXCLUSIVE_FULLSCREEN]

func _fullscreen(enabled: bool) -> void:
	get_window().mode = Window.MODE_FULLSCREEN if enabled else Window.MODE_MAXIMIZED
	display.text = "Passer en mode fenêtré" if enabled else "Passer en plein écran"

func _update_effects() -> void:
	PageFlipPanel.reduced_motion = reduced
	effects.text = "Réduire les effets  ·  " + ("Oui" if reduced else "Non")

func _size_caption() -> void:
	size_button.text = "Taille du texte  ·  " + SIZES[reading_size]

func _cycle_size() -> void:
	reading_size = (reading_size+1) % SIZES.size()
	config.set_value("display","reading_size",reading_size)
	_write_settings()
	_size_caption()
	reading_size_changed.emit(reading_size)

func _toggle_effects() -> void:
	reduced = not reduced
	config.set_value("display","reduced_effects",reduced)
	_write_settings()
	_update_effects()

func _toggle_display() -> void:
	var enabled := not _is_fullscreen()
	_fullscreen(enabled)
	config.set_value("display","fullscreen",enabled)
	_write_settings()

func _style_shortcut() -> void:
	var item: Button = session.shortcut
	Style.decorate(item)
	item.custom_minimum_size = Vector2(158,39)
	item.add_theme_font_size_override("font_size",20)
	get_viewport().size_changed.connect(_resize_shortcut)
	_resize_shortcut()
	item.text = "Menu  ·  Échap"
	Trim.dress(item,Trim.SHORTCUT)
	Trim.dress(session.ledger,Trim.SHORTCUT,0,20)

func _resize_shortcut() -> void:
	var size_px := get_viewport_rect().size
	var factor := clampf(minf(size_px.x/1280.,size_px.y/720.),1.,3.)
	session.shortcut.position = (Vector2(12,10)*factor).round()
	session.shortcut.custom_minimum_size = (Vector2(158,39)*factor).round()
	session.shortcut.add_theme_font_size_override("font_size",roundi(20*factor))
	session.shortcut.reset_size()

func _rule(x: int,y: int) -> void:
	for side in [-1,1]:
		var line := ColorRect.new()
		line.color = Color("79442588")
		place(line,x+side*84-65,y,130,1)
		var gem := ColorRect.new()
		gem.color = RED
		place(gem,x+side*12,y-2,4,4)
		gem.rotation = PI/4
	var center := ColorRect.new()
	center.color = RED
	place(center,x,y-6,9,9)
	center.rotation = PI/4

func _action(group: String,y: int,caption_text: String,action: Callable,primary := false) -> Button:
	var item := button(893,y,404,caption_text,action,primary)
	item.size.y = 58
	item.add_theme_font_size_override("font_size",27)
	item.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	if not controls.has(group):
		controls[group] = []
	controls[group].append(item)
	return item

func _visibility() -> void:
	if not visible:
		session.pending_creation = {}
		session.resume_duel()
		if entrance:
			entrance.kill()
		if pages.turning:
			pages.cancel()

func _chapter(id: String, data := {}) -> String:
	if id=="fin_cinquante": return "Chapitre II"
	if id.begins_with("i3_") and data.get("jour",0)==6: return "Chapitre IV"
	if id in ["p_titre","p_seuil"]: return "Chapitre I"
	if id=="i3_matin_karn": return "Chapitre IV"
	var chapters := {"p":"Prologue","i1":"Chapitre I","i2":"Chapitre II","i3":"Chapitre III","i4":"Chapitre IV"}
	return chapters.get(id.get_slice("_",0),"Brumeval")

func open_book(section: String) -> void:
	if session.title_screen and session.title_screen.visible and not session.busy:
		session._change(_present.bind(section),false,true)
		return
	_present(section)

func _present(section: String) -> void:
	entry = section
	hunter_name.text = session.story.vars.get("nom","")
	chapter.text = _chapter(session.story.get_current_scene_id(),session.story.vars) if session.reading or session.in_duel() or session.story._end_screen.visible else "Brumeval"
	show()
	_render(section)
	modulate.a = 0
	entrance = create_tween()
	entrance.tween_property(self,"modulate:a",1.0,0.19)

func _switch(section: String) -> void:
	if not pages.turning:
		pages.flip(_render.bind(section))

func back() -> void:
	if pages.turning:
		pages.cancel()
	if screen == entry:
		if session.title_screen and session.title_screen.visible:
			session._change(hide,false,true)
		else:
			hide()
	elif screen == "audio" and entry != "audio":
		_switch("options")
	elif screen=="chapters":
		_switch("load")
	elif screen == "confirm_load":
		_switch("load")
	else:
		_switch(entry)

func _render(section: String) -> void:
	screen = section
	for group in controls:
		for item in controls[group]:
			item.visible = group == section or (group == "back" and section != "home")
	caption.text = "L E   G R I M O I R E"
	heading.text = {"chapters":"Chapitres","confirm_load":"Charger","home":"Menu","audio":"Son","load":"Charger","save":"Sauvegarder","create":"Nouveau contrat","quit":"Quitter","title":"Menu principal","options":"Options"}[section]
	notice.text = ""
	message.visible = section in ["confirm_load","save","create","quit","title"]
	session.close_menu.text = "Annuler" if message.visible else "Retour"
	var focus: Button = session.close_menu
	match section:
		"home":
			focus = controls.home[0]
			var duel: bool = session.in_duel()
			focus.text = "Reprendre" if session.reading or duel else "Retour"
			if session.manual:
				session.manual.visible = not duel
				session.manual.disabled = not session.reading
				controls.home[2].visible = not duel
				controls.home[2].disabled = not session.has_saves()
			var shown: Array = controls.home.filter(func(b): return b.visible)
			var spacing := 67 if shown.size() == 6 else 76
			for i in shown.size():
				shown[i].position.y = 438 + (i-(shown.size()-1)*.5)*spacing
			if duel:
				notice.text = "Si vous quittez le duel, la partie reprendra à la page qui précède le combat."
		"options":
			display.text = "Passer en mode fenêtré" if _is_fullscreen() else "Passer en plein écran"
			focus = controls.options[0]
		"audio":
			focus = mute
		"chapters":
			for i in 4:
				var entry_data: Dictionary = session.slot_data("chapter%d" % (i+1))
				var chapter_button: Button = controls.chapters[i]
				chapter_button.disabled = entry_data.is_empty()
				chapter_button.text = "Chapitre "+["I","II","III","IV"][i]
				if not entry_data.is_empty():
					chapter_button.text += "  ·  "+str(entry_data.vars.get("nom",""))
					if focus == session.close_menu: focus = chapter_button
		"load":
			for slot in session.slots:
				var item: Button = session.slots[slot]
				var data: Dictionary = session.slot_data(slot)
				item.disabled = data.is_empty()
				item.text = SLOTS[slot] + "\n" + _description(slot,data)
		"confirm_load":
			var chapter_name := _chapter(session.slot_data("auto").scene,session.slot_data("auto").vars)
			message.text = "Charger cette sauvegarde ?\n\nVotre partie en cours (%s) sera remplacée." % chapter_name
		"save":
			message.text = "Remplacer la sauvegarde manuelle ?\n\n" + _description("manual",session.slot_data("manual"))
		"create":
			message.text = "Signer ce contrat remplacera votre sauvegarde automatique.\n\nLa sauvegarde manuelle est conservée."
		"title":
			message.text = "Revenir au menu principal ?"
			if session.in_duel():
				message.text += "\n\nLa partie reprendra à la page qui précède le combat."
			elif session.reading:
				if session.slot_data("auto").get("scene","") == session.story.get_current_scene_id():
					message.text += "\n\nVotre partie est enregistrée.\n« Continuer » reprendra ici."
				else:
					message.text += "\n\nCette page n’a pas été enregistrée."
		"quit":
			message.text = "Quitter Les Cloches de Karn ?\n\nLa partie reprendra à partir de votre dernière sauvegarde." if session.has_saves() else "Voulez-vous quitter le jeu ?"
			if session.in_duel():
				message.text = "Quitter le jeu ?\n\nLa partie reprendra à la page qui précède le combat."
	# Keep keyboard navigation inside the open spread.
	var choices: Array[Control] = []
	for item in controls[section]:
		if item.visible and (item is HSlider or (item is Button and not item.disabled)):
			choices.append(item)
	if section != "home":
		choices.append(session.close_menu)
	choices.sort_custom(func(a,b): return a.position.y < b.position.y)
	for i in choices.size():
		var item := choices[i]
		item.focus_previous = item.get_path_to(choices[i-1])
		item.focus_next = item.get_path_to(choices[(i+1)%choices.size()])
		item.focus_neighbor_top = item.focus_previous
		item.focus_neighbor_bottom = item.focus_next
		item.focus_neighbor_left = NodePath(".")
		item.focus_neighbor_right = NodePath(".")
	focus.grab_focus()

func _description(slot: String,data: Dictionary) -> String:
	var path: String = session._path(slot)
	if data.is_empty():
		return "Fichier incompatible" if FileAccess.file_exists(path) else "Emplacement vide"
	var date := Time.get_datetime_dict_from_unix_time(FileAccess.get_modified_time(path)+Time.get_time_zone_from_system().bias*60)
	var place_name: String = _chapter(data.scene,data.vars)
	return "%s   ·   %02d/%02d/%d à %02d h %02d" % [place_name,date.day,date.month,date.year,date.hour,date.minute]

func _request_save() -> void:
	if FileAccess.file_exists(session.file_path):
		_switch("save")
	else:
		_save_manual()

func _save_manual() -> void:
	var ok: bool = session._save()
	_render("home")
	notice.text = "Partie sauvegardée." if ok else "Impossible de sauvegarder."

func _load_slot(slot: String) -> void:
	var current: Dictionary = session.slot_data("auto")
	if slot != "auto" and not current.is_empty() and (slot.begins_with("chapter") or current.scene != session.slot_data(slot).get("scene","")):
		pending_slot = slot
		if visible:
			_switch("confirm_load")
		else:
			open_book("confirm_load")
		return
	session.load_with_transition(slot)

func _confirm_load() -> void:
	session.load_with_transition(pending_slot)

func _quit() -> void:
	get_tree().quit()

func _audio_setup() -> void:
	config_path = session.file_path.get_basename()+"_audio.cfg"
	config.load(config_path)
	mute = _action("audio",502,"",_toggle_mute,true)
	for key in LEVELS:
		var y := 282 + levels.size()*71
		var title := label(896,y,310,31,24,LEVELS[key])
		title.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		var value := label(1190,y,102,31,23)
		value.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		var slider := HSlider.new()
		place(slider,894,y+32,402,30)
		slider.mouse_default_cursor_shape = CURSOR_POINTING_HAND
		slider.scrollable = false
		for state in ["slider","grabber_area","grabber_area_highlight"]:
			var bar := StyleBoxFlat.new()
			bar.bg_color = Color("58332244") if state == "slider" else RED
			bar.content_margin_top = 3
			bar.content_margin_bottom = 3
			bar.set_corner_radius_all(3)
			slider.add_theme_stylebox_override(state,bar)
		slider.self_modulate = Color("a87045")
		levels[key] = slider
		controls.audio.append_array([slider,title,value])
		slider.value = config.get_value("audio",key,100)
		value.text = "%d %%" % slider.value
		slider.value_changed.connect(func(amount: float):
			value.text = "%d %%" % amount
			config.set_value("audio",key,amount)
			_apply_volume()
			if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
				_write_settings())
		slider.drag_ended.connect(func(_changed: bool): _write_settings())
	_apply_volume()

func _toggle_mute() -> void:
	config.set_value("audio","mute",not config.get_value("audio","mute",false))
	_apply_volume()
	_write_settings()

func _apply_volume() -> void:
	var muted: bool = config.get_value("audio","mute",false)
	mute.text = "Réactiver le son" if muted else "Couper le son"
	var gain := float(session.options.get("volume",0.65))
	gain *= 0 if muted else levels.master.value/100.0
	session.music.volume_db = linear_to_db(gain*levels.music.value/100.0)
	session.sound.volume_db = linear_to_db(gain*levels.sound.value/100.0)

func _write_settings() -> void:
	if not session.preview and config.save(config_path) != OK:
		notice.text = "Réglages disponibles pour cette session seulement."
