@tool
extends VBoxContainer

const DIR := "res://story/scenes/"
var dirty := false
var files := {}
var originals := {}
var current := ""
var search := LineEdit.new()
var scenes := ItemList.new()
var fields := VBoxContainer.new()
var status := Label.new()
var save_button := Button.new()
var reload_button := Button.new()
var picker := EditorFileDialog.new()
var target: LineEdit
var graph := preload("res://addons/story_editor/graph.gd").new()
var active_id := ""
var actions := preload("res://addons/story_editor/scene_actions.gd").new()
var pending_delete := ""
var manifest_raw := ""
var incomplete := false


func _ready() -> void:
	custom_minimum_size.y = 355
	size_flags_vertical = SIZE_EXPAND_FILL
	var bar := HBoxContainer.new()
	add_child(bar)
	var title := Label.new()
	title.text = "  WAYMARK    /    Scénario     "
	bar.add_child(title)
	status.size_flags_horizontal = SIZE_EXPAND_FILL
	status.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	bar.add_child(status)
	var toggle := Button.new()
	toggle.text = "Graphe"
	toggle.toggle_mode = true
	toggle.button_pressed = true
	bar.add_child(toggle)
	var arrange := Button.new()
	arrange.text = "Réorganiser"
	bar.add_child(arrange)
	arrange.pressed.connect(graph.layout_nodes)
	for button in [reload_button, save_button]:
		bar.add_child(button)
	reload_button.text = "Actualiser"
	reload_button.pressed.connect(func():
		if not dirty:
			refresh()
			return
		var confirm := ConfirmationDialog.new()
		add_child(confirm)
		confirm.dialog_text = "Abandonner les modifications de " + current + " ?"
		confirm.confirmed.connect(func():
			dirty = false
			refresh()
		)
		confirm.visibility_changed.connect(func():
			if not confirm.visible:
				confirm.queue_free()
		)
		confirm.popup_centered()
	)
	save_button.text = "Enregistrer"
	save_button.pressed.connect(save)
	var tools := HBoxContainer.new()
	add_child(tools)
	for pair in [["Projet et modules",_studio.bind(true)],["Règles de la scène",_studio.bind(false)],["Valider",_validate_story],["Jouer cette scène",_preview]]:
		var command := Button.new()
		command.text = pair[0]
		command.pressed.connect(pair[1])
		tools.add_child(command)
	var split := HSplitContainer.new()
	split.size_flags_vertical = SIZE_EXPAND_FILL
	add_child(split)
	var nav := VBoxContainer.new()
	nav.custom_minimum_size.x = 190
	split.add_child(nav)
	nav.add_child(actions)
	actions.insert_scene.connect(_insert_scene)
	actions.remove_scene.connect(_remove_scene)
	search.placeholder_text = "Rechercher une scène…"
	search.clear_button_enabled = true
	search.text_changed.connect(_filter)
	nav.add_child(search)
	scenes.size_flags_vertical = SIZE_EXPAND_FILL
	scenes.item_selected.connect(_select)
	nav.add_child(scenes)
	var workspace := HSplitContainer.new()
	workspace.size_flags_horizontal = SIZE_EXPAND_FILL
	split.add_child(workspace)
	graph.size_flags_horizontal = SIZE_EXPAND_FILL
	workspace.add_child(graph)
	graph.inspect.connect(_inspect)
	graph.redirect.connect(_redirect)
	toggle.toggled.connect(func(on):
		graph.visible = on
		arrange.visible = on
		if on:
			graph.focus_scene(active_id)
	)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size.x = 370
	workspace.add_child(scroll)
	fields.size_flags_horizontal = SIZE_EXPAND_FILL
	scroll.add_child(fields)
	add_child(picker)
	picker.file_mode = EditorFileDialog.FILE_MODE_OPEN_FILE
	picker.access = EditorFileDialog.ACCESS_RESOURCES
	picker.filters = PackedStringArray(["*.png,*.jpg,*.jpeg,*.webp,*.svg ; Images"])
	picker.file_selected.connect(_picked)
	refresh()


func refresh() -> void:
	if dirty:
		return
	files.clear()
	originals.clear()
	pending_delete = ""
	manifest_raw = FileAccess.get_file_as_string("res://story/story.json")
	var invalid := PackedStringArray()
	for name in DirAccess.get_files_at(DIR):
		if not name.ends_with(".json"):
			continue
		var raw := FileAccess.get_file_as_string(DIR + name)
		var data = JSON.parse_string(raw)
		if not data is Dictionary or not data.get("scenes") is Array:
			invalid.append(name)
			continue
		files[name] = data
		originals[name] = raw
	incomplete = not invalid.is_empty() or not JSON.parse_string(manifest_raw) is Dictionary
	graph.rebuild(files)
	_filter(search.text)
	if search.text.is_empty() and graph.entries.has(graph.start):
		_inspect(graph.start)
		graph.focus_scene(graph.start)
	if not invalid.is_empty():
		status.text = "Fichiers ignorés • " + ", ".join(invalid)


func _filter(query: String) -> void:
	if dirty:
		return
	scenes.clear()
	for name in files:
		for scene in files[name].scenes:
			if not scene is Dictionary or not scene.get("id") is String:
				continue
			if not query.is_empty() and scene.id.findn(query) < 0:
				continue
			var index := scenes.add_item(scene.id)
			scenes.set_item_metadata(index, [name, scene])
			scenes.set_item_tooltip(index, name)
	if scenes.item_count:
		scenes.select(0)
		_select(0)
	else:
		_clear()
		active_id = ""
		status.text = "Aucune scène trouvée"
	_lock()


func _clear() -> void:
	for child in fields.get_children():
		fields.remove_child(child)
		child.queue_free()


func _inspect(id: String) -> void:
	if dirty and id != active_id:
		graph.focus_scene.call_deferred(active_id,false)
		status.text = "Enregistrez ou abandonnez les modifications avant de changer de scène."
		return
	if not search.text.is_empty() and id.findn(search.text) < 0:
		search.text = ""
		_filter("")
	for index in scenes.item_count:
		if scenes.get_item_text(index) == id:
			scenes.select(index)
			scenes.ensure_current_is_visible()
			_select(index, false)
			return


func _redirect(id: String, port: Dictionary, destination: String) -> void:
	_inspect(id)
	if id != active_id or port.data.get(port.key) == destination:
		return
	_change(port.data,port.key,destination)
	graph.draw_routes()
	status.text = id + " → " + destination + "   •   Modifié"


func _select(index: int, center := true) -> void:
	if dirty:
		return
	_clear()
	var meta: Array = scenes.get_item_metadata(index)
	current = meta[0]
	var scene: Dictionary = meta[1]
	active_id = scene.id
	_lock()
	graph.focus_scene(active_id,center)
	status.text = current + "    /    " + scene.id
	if scene.get("combat") is Dictionary:
		var labels := {"player_name":"Personnage","enemy_name":"Adversaire","opening":"Introduction",
			"background":"Décor","player_portrait":"Portrait du héros","enemy_portrait":"Portrait adverse",
			"artwork":"Image complète","damage_effect":"Impact"}
		for key in labels:
			_field(scene.combat,key,labels[key],key not in ["player_name","enemy_name","opening"])
	elif scene.get("end") is Dictionary:
		_field(scene.end,"title","Titre de fin")
	else:
		_field(scene,"chapter","Chapitre")
		_field(scene,"heading","Titre")
		if scene.get("text") is Array:
			for i in scene.text.size():
				var block = scene.text[i]
				if block is Dictionary:
					_field(block,"text","Passage %d" % (i+1),false,true)
				elif block is String:
					_field(scene.text,i,"Passage %d" % (i+1),false,true)
		else:
			_field(scene,"text","Récit",false,true)
		_field(scene,"illustration","Illustration",true)
		_field(scene,"character","Personnage",true)
		_field(scene,"caption","Légende")
		for i in scene.get("choices",[]).size():
			var choice = scene.choices[i]
			if choice is Dictionary:
				_field(choice,"text","Choix %d" % (i+1))
	fields.get_parent().scroll_vertical = 0


func _field(data, key, title: String, image := false, multiline := false) -> void:
	var row := HBoxContainer.new()
	fields.add_child(row)
	var label := Label.new()
	label.text = title
	label.custom_minimum_size.x = 160
	row.add_child(label)
	var value = data[key] if data is Array else data.get(key)
	var edit = TextEdit.new() if multiline else LineEdit.new()
	edit.size_flags_horizontal = SIZE_EXPAND_FILL
	edit.text = value if value is String else ""
	row.add_child(edit)
	if multiline:
		edit.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
		edit.custom_minimum_size.y = 106
		edit.text_changed.connect(func(): _change(data,key,edit.text))
	else:
		edit.text_changed.connect(func(text): _change(data,key,text))
	if image:
		edit.placeholder_text = "res://… ou {variable}"
		var browse := Button.new()
		browse.text = "Parcourir…"
		row.add_child(browse)
		browse.pressed.connect(func():
			target = edit
			picker.popup_centered_ratio(0.65)
		)


func _picked(path: String) -> void:
	if is_instance_valid(target):
		target.text = path
		target.text_changed.emit(path)


func _change(data, key, value: String) -> void:
	data[key] = value
	dirty = true
	status.text = current + "    •    Modifié"
	_lock()


func _lock() -> void:
	actions.update_state(files,current,active_id,graph.start,dirty or incomplete)
	search.editable = not dirty
	scenes.mouse_filter = MOUSE_FILTER_IGNORE if dirty else MOUSE_FILTER_STOP
	scenes.focus_mode = FOCUS_NONE if dirty else FOCUS_ALL
	reload_button.text = "Abandonner…" if dirty else "Actualiser"
	save_button.disabled = not dirty


func _insert_scene(file: String, scene: Dictionary) -> void:
	if dirty or graph.entries.has(scene.id) or not files.has(file):
		return
	files[file].scenes.append(scene)
	graph.rebuild(files)
	search.text = ""
	_filter("")
	_inspect(scene.id)
	graph.focus_scene(scene.id)
	dirty = true
	status.text = "Nouvelle scène • " + scene.id + " • À enregistrer"
	_lock()


func _remove_scene(id: String) -> void:
	if dirty or id != active_id or not actions.blockers(id).is_empty():
		return
	var scene: Dictionary = graph.entries[id].scene
	files[current].scenes.erase(scene)
	pending_delete = id
	active_id = ""
	dirty = true
	_clear()
	scenes.clear()
	graph.rebuild(files)
	status.text = "Suppression de " + id + " • À enregistrer"
	_lock()


func _sources_unchanged() -> bool:
	if FileAccess.get_file_as_string("res://story/story.json") != manifest_raw:
		return false
	var count := 0
	for file in DirAccess.get_files_at(DIR):
		if file.ends_with(".json"):
			count += 1
			if originals.get(file) != FileAccess.get_file_as_string(DIR+file):
				return false
	return count == originals.size()


func save() -> void:
	if not dirty:
		return
	var path := DIR + current
	if not pending_delete.is_empty() and not _sources_unchanged():
		status.text = "Scénario modifié sur disque • abandonnez puis actualisez"
		return
	for scene in files[current].scenes:
		if scene is Dictionary and scene.get("combat") is Dictionary and str(scene.combat.get("enemy_name","")).strip_edges().is_empty():
			status.text = "Le nom de l’adversaire est obligatoire"
			return
	if not FileAccess.file_exists(path) or FileAccess.get_file_as_string(path) != originals[current]:
		status.text = "Conflit sur " + current + " — fichier externe préservé"
		return
	var raw := JSON.stringify(files[current],"  ",false,true) + "\n"
	var temp := path + ".tmp"
	var file := FileAccess.open(temp,FileAccess.WRITE)
	if not file:
		status.text = "Écriture impossible • " + current
		return
	file.store_string(raw)
	file.close()
	if FileAccess.get_file_as_string(temp) != raw or JSON.parse_string(raw) == null:
		status.text = "Vérification impossible"
		return
	if DirAccess.copy_absolute(path,path+".bak") != OK or DirAccess.rename_absolute(temp,path) != OK:
		status.text = "Échec de sauvegarde • " + current
		return
	originals[current] = raw
	dirty = false
	if not pending_delete.is_empty():
		refresh()
		return
	graph.draw_routes()
	_lock()
	status.text = current + "    •    Enregistré"


func _studio(project: bool) -> void:
	if dirty or incomplete or (not project and active_id.is_empty()):
		status.text = "Enregistrez les modifications et vérifiez les fichiers avant de continuer."
		return
	var config: Dictionary = JSON.parse_string(manifest_raw)
	var dialog := preload("res://addons/story_editor/studio.gd").new()
	add_child(dialog)
	dialog.commit.connect(_commit.bind(dialog,project))
	dialog.open(config if project else graph.entries[active_id].scene,config,graph.entries.keys(),project)


func _report(config: Dictionary, replacement := {}) -> Dictionary:
	var all := {}
	var issues := []
	for doc in files.values():
		for scene in doc.scenes:
			if not scene is Dictionary or not scene.has("id"):
				issues.append("Scène sans identifiant")
				continue
			if all.has(scene.id):
				issues.append("Identifiant en double • " + scene.id)
			all[scene.id] = replacement if replacement.get("id") == scene.id else scene
	if incomplete:
		issues.append("Fichiers illisibles")
	return StoryValidator.validate(all,config.get("start_scene",""),issues)


func _commit(data: Dictionary, dialog, project: bool) -> void:
	if not _sources_unchanged():
		dialog.notice.text = "Fichiers modifiés sur disque. Fermez puis actualisez."
		return
	var report := _report(data if project else JSON.parse_string(manifest_raw),{} if project else data)
	if not report.errors.is_empty():
		dialog.notice.text = report.errors[0]
		return
	var id := active_id
	if project:
		var path := "res://story/story.json"
		var raw := JSON.stringify(data,"  ",false,true)+"\n"
		var temp := path+".tmp"
		var file := FileAccess.open(temp,FileAccess.WRITE)
		if not file:
			dialog.notice.text = "Écriture impossible"
			return
		file.store_string(raw)
		file.close()
		if FileAccess.get_file_as_string(temp)!=raw or DirAccess.copy_absolute(path,path+".bak")!=OK or DirAccess.rename_absolute(temp,path)!=OK:
			dialog.notice.text = "Échec de sauvegarde"
			return
	else:
		var list: Array = files[current].scenes
		var pos := list.find(graph.entries[id].scene)
		var original = list[pos]
		list[pos] = data
		dirty = true
		save()
		if dirty:
			list[pos] = original
			dirty = false
			_lock()
			dialog.notice.text = status.text
			return
	dialog.hide()
	dialog.queue_free()
	refresh()
	if graph.entries.has(id):
		_inspect(id)
		graph.focus_scene(id)
	status.text = "Enregistré"


func _validate_story() -> bool:
	var report := _report(JSON.parse_string(manifest_raw))
	var dialog := AcceptDialog.new()
	add_child(dialog)
	dialog.title = "Contrôle du scénario"
	dialog.dialog_text = "%d scènes • %d erreurs • %d avertissements\n" % [graph.entries.size(),report.errors.size(),report.warnings.size()]
	dialog.dialog_text += "\n".join(report.errors) + "\n" + "\n".join(report.warnings)
	dialog.confirmed.connect(dialog.queue_free)
	dialog.canceled.connect(dialog.queue_free)
	dialog.popup_centered()
	return report.errors.is_empty()


func _preview() -> void:
	if dirty or active_id.is_empty() or incomplete:
		status.text = "Sélectionnez une scène enregistrée."
		return
	if not _report(JSON.parse_string(manifest_raw)).errors.is_empty():
		_validate_story()
		return
	var file := FileAccess.open("res://.godot/waymark_preview.txt",FileAccess.WRITE)
	if file:
		file.store_string(active_id)
		file.close()
		EditorInterface.play_custom_scene("res://scenes/story/preview.tscn")

