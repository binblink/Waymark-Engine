@tool
extends AcceptDialog

signal commit(data: Dictionary)
var draft: Dictionary
var manifest: Dictionary
var ids: Array
var section: VBoxContainer
var tabs := TabContainer.new()
var notice := Label.new()
var general := false
var pick := EditorFileDialog.new()
var destination: LineEdit
var audio := AudioStreamPlayer.new()
var index := 0


func _ready() -> void:
	dialog_hide_on_ok = false
	ok_button_text = "Appliquer et enregistrer"
	add_cancel_button("Annuler")
	confirmed.connect(_submit)
	close_requested.connect(queue_free)
	canceled.connect(queue_free)
	var column := VBoxContainer.new()
	add_child(column)
	column.add_child(tabs)
	tabs.size_flags_vertical = Control.SIZE_EXPAND_FILL
	column.add_child(notice)
	notice.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(pick)
	pick.file_mode = EditorFileDialog.FILE_MODE_OPEN_FILE
	pick.access = EditorFileDialog.ACCESS_RESOURCES
	pick.file_selected.connect(func(path):
		if is_instance_valid(destination):
			destination.text = path
			destination.text_changed.emit(path)
	)
	add_child(audio)


func open(data: Dictionary, config: Dictionary, scenes: Array, project: bool) -> void:
	general = project
	draft = data.duplicate(true)
	manifest = draft if general else config
	ids = scenes
	title = "Waymark  /  Projet" if general else "Waymark  /  " + str(data.get("id",""))
	_build()
	popup_centered_clamped(Vector2i(940,690),0.9)


func _submit() -> void:
	if general:
		if draft.get("saves",false) and str(draft.get("save_id","main")).strip_edges().is_empty():
			notice.text = "Indiquez un identifiant de sauvegarde."
			return
		for item in draft.get("attributes",[]):
			if not draft.variables.has(item.id) or not str(draft.variables[item.id]).is_valid_float():
				notice.text = "Valeur numérique attendue pour " + item.id
				return
	commit.emit(draft)


func _build() -> void:
	for child in tabs.get_children():
		tabs.remove_child(child)
		child.queue_free()
	if general:
		_project()
	else:
		_scene()
	tabs.current_tab = clampi(index,0,tabs.get_tab_count()-1)


func _refresh() -> void:
	index = tabs.current_tab
	_build.call_deferred()


func _tab(label: String) -> void:
	var scroll := ScrollContainer.new()
	scroll.name = label
	scroll.follow_focus = true
	tabs.add_child(scroll)
	section = VBoxContainer.new()
	section.add_theme_constant_override("separation",9)
	section.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(section)


func _row(title_text: String) -> HBoxContainer:
	var row := HBoxContainer.new()
	section.add_child(row)
	var label := Label.new()
	label.text = title_text
	label.custom_minimum_size.x = 205
	row.add_child(label)
	return row


func _heading(value: String) -> HBoxContainer:
	section.add_child(HSeparator.new())
	var row := _row(value)
	row.get_child(0).modulate = Color("85d4ff")
	return row


func _button(row: Control, label: String, action: Callable) -> void:
	var button := Button.new()
	button.text = label
	button.pressed.connect(action)
	row.add_child(button)


func _input_field(row: Control, text: String) -> LineEdit:
	var field := LineEdit.new()
	field.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	field.text = text
	row.add_child(field)
	return field


func _text(obj, key, label: String, typed := false) -> LineEdit:
	var row := _row(label)
	var value = obj[key] if obj is Array else obj.get(key,"")
	var field := _input_field(row,str(value))
	field.text_changed.connect(func(s):
		obj[key] = _scalar(s) if typed else s
	)
	return field


func _scalar(s: String) -> Variant:
	if s.is_valid_int():
		return s.to_int()
	if s.is_valid_float():
		return s.to_float()
	if s in ["true","false"]:
		return s == "true"
	return s


func _option(obj: Dictionary, key: String, label: String, values: Array, refresh := false) -> void:
	var row := _row(label)
	var options := OptionButton.new()
	options.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(options)
	for v in values:
		options.add_item(str(v))
		if obj.get(key) == v:
			options.select(options.item_count-1)
	options.item_selected.connect(func(i):
		obj[key] = values[i]
		if refresh:
			_refresh()
	)


func _num(obj: Dictionary, key: String, label: String, fallback: float, lo: float, hi: float, step := 1.0) -> void:
	var spin := SpinBox.new()
	spin.min_value = lo
	spin.max_value = hi
	spin.step = step
	spin.value = float(obj.get(key,fallback))
	spin.value_changed.connect(func(v): obj[key] = v)
	_row(label).add_child(spin)


func _check(key: String, label: String, fallback := false) -> void:
	var box := CheckButton.new()
	box.button_pressed = draft.get(key,fallback)
	box.toggled.connect(func(on): draft[key] = on)
	_row(label).add_child(box)


func _color(style: Dictionary, key: String, label: String, fallback: String) -> void:
	var picker := ColorPickerButton.new()
	picker.custom_minimum_size.x = 120
	picker.color = Color.from_string(style.get(key,fallback),Color.WHITE)
	picker.color_changed.connect(func(c): style[key] = c.to_html())
	_row(label).add_child(picker)


func _media(obj: Dictionary, key: String, label: String, music := false) -> void:
	var field := _text(obj,key,label)
	var row := field.get_parent()
	_button(row,"Parcourir",func():
		destination = field
		pick.filters = PackedStringArray(["*.wav,*.mp3,*.ogg" if music else "*.png,*.jpg,*.jpeg,*.webp,*.svg"])
		pick.popup_centered_ratio(0.7)
	)
	if music:
		_button(row,"Écouter / Stop",func():
			if audio.playing:
				audio.stop()
			elif ResourceLoader.exists(field.text,"AudioStream"):
				audio.stream = load(field.text)
				audio.play()
		)
	else:
		if not general and not manifest.get("library",{}).is_empty():
			var menu := MenuButton.new()
			menu.text = "Bibliothèque"
			row.add_child(menu)
			var popup := menu.get_popup()
			for id in manifest.library:
				popup.add_item(id)
			popup.index_pressed.connect(func(i):
				field.text = "@" + popup.get_item_text(i)
				field.text_changed.emit(field.text)
			)
		var art := TextureRect.new()
		art.custom_minimum_size = Vector2(90,60)
		art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		row.add_child(art)
		var paint := func(path):
			if path.begins_with("@"):
				path = manifest.get("library",{}).get(path.substr(1),{}).get("path","")
			art.texture = load(path) if path.begins_with("res://") and ResourceLoader.exists(path,"Texture2D") else null
		field.text_changed.connect(paint)
		paint.call(field.text)


func _named(add: Callable) -> void:
	var row := _row("Nouvel identifiant")
	var field := _input_field(row,"")
	_button(row,"Ajouter",func():
		var id := field.text.strip_edges()
		if not id.is_valid_identifier() or draft.variables.has(id) or draft.library.has(id):
			notice.text = "Identifiant incorrect ou déjà utilisé."
			return
		add.call(id)
		_refresh()
	)


func _project() -> void:
	for key in ["variables","library","preview_vars"]:
		if not draft.has(key):
			draft[key] = {}
	if not draft.has("attributes"):
		draft.attributes = []
	_tab("Jeu")
	_text(draft,"title","Titre")
	_option(draft,"start_scene","Première scène",ids)
	_heading("Progression")
	_check("character_creation","Création du chasseur")
	_check("saves","Sauvegarde manuelle")
	_check("autosave","Automatique en lecture")
	_text(draft,"save_id","Emplacement").placeholder_text = "main"
	_tab("Variables")
	_named(func(id): draft.variables[id] = 0)
	for id in draft.variables:
		var field := _text(draft.variables,id,id,true)
		if not draft.attributes.any(func(a): return a.id == id):
			if draft.variables[id] is int or draft.variables[id] is float:
				_button(field.get_parent(),"Afficher dans la fiche",func():
					draft.attributes.append({"id":id,"label":id,"kind":"Caractéristique"})
					_refresh()
				)
			_button(field.get_parent(),"Retirer",func():
				draft.variables.erase(id)
				_refresh()
			)
	_heading("Valeurs de test uniquement")
	for id in draft.preview_vars:
		var edit := _text(draft.preview_vars,id,id,true)
		_button(edit.get_parent(),"Retirer",func():
			draft.preview_vars.erase(id)
			_refresh()
		)
	var line := _row("Variable de test")
	var key := _input_field(line,"")
	_button(line,"Ajouter",func():
		if key.text.is_valid_identifier():
			draft.preview_vars[key.text] = 0
			_refresh()
	)
	_tab("Inventaire")
	_named(func(id):
		draft.attributes.append({"id":id,"label":id,"kind":"Objet"})
		draft.variables[id] = 0
	)
	for item in draft.attributes:
		var row := _heading(item.id)
		_button(row,"Masquer dans la fiche",func():
			draft.attributes.erase(item)
			_refresh()
		)
		_text(item,"label","Nom affiché")
		_option(item,"kind","Catégorie",["Objet","Caractéristique"])
		_num(draft.variables,item.id,"Valeur initiale",0,0,999999)
	_tab("Bibliothèque")
	_named(func(id): draft.library[id] = {"kind":"Personnage","path":""})
	for id in draft.library:
		var row := _heading("@"+id)
		_button(row,"Retirer du catalogue",func():
			draft.library.erase(id)
			_refresh()
		)
		_option(draft.library[id],"kind","Type",["Personnage","Décor","Illustration"])
		_media(draft.library[id],"path","Image")
	_tab("Interface")
	_theme_controls()
	_tab("Son")
	_media(draft,"music","Musique par défaut",true)
	_media(draft,"sound","Son de transition",true)
	_num(draft,"volume","Volume",0.65,0,1,0.01)

func _scene() -> void:
	_tab("Scène")
	_media(draft,"music","Musique",true)
	_media(draft,"sound","Son d’entrée",true)
	if draft.has("end"):
		_option(draft.end,"type","Issue",["victory","death"])
		_text(draft.end,"title","Conclusion")
		return
	if draft.has("combat"):
		_combat()
		return
	_media(draft,"illustration","Illustration")
	_media(draft,"character","Personnage")
	if draft.has("next"):
		_option(draft,"next","Suite ou repli",ids)
	if draft.get("text") is Array:
		for i in draft.text.size():
			if draft.text[i] is Dictionary:
				_heading("Passage %d" % (i+1))
				_condition(draft.text[i],"condition")
	if not draft.get("choices",[]).size():
		_button(_heading("Modules"),"Ajouter un duel",func():
			var dest = draft.get("next",ids.front())
			draft.combat = {"enemy_name":"Adversaire","enemy_skill":6,"enemy_stamina":9,
				"player_skill_var":"habilete","player_stamina_var":"endurance","player_luck_var":"chance",
				"victory_next":dest,"defeat_next":dest}
			_refresh()
		)
	_tab("Choix et règles")
	_button(_heading("Parcours"),"Ajouter un choix",func():
		if not draft.has("choices"):
			draft.choices = []
		draft.choices.append({"text":"Nouveau choix","next":draft.get("next",ids.front())})
		_refresh()
	)
	for choice in draft.get("choices",[]):
		var row := _heading("Choix")
		_button(row,"Supprimer",func():
			draft.choices.erase(choice)
			if draft.choices.is_empty() and not draft.has("next"):
				draft.next = ids.front()
			_refresh()
		)
		_text(choice,"text","Libellé")
		if choice.has("requires_flag"):
			if choice.requires_flag is Array:
				for i in choice.requires_flag.size():
					_text(choice.requires_flag,i,"Drapeau requis")
			else:
				_text(choice,"requires_flag","Drapeau requis")
		_condition(choice,"condition")
		_text(choice,"flag","Drapeau activé")
		_effects(choice,"effects","Effets communs")
		if choice.has("roll"):
			var roll: Dictionary = choice.roll
			_text(roll,"dice","Dé unique (1dN)")
			_text(roll,"stat","Caractéristique")
			_num(roll,"difficulty","Difficulté",0,-9999,9999)
			_option(roll,"success_next","Réussite",ids)
			_effects(roll,"success_effects","Effets de réussite")
			_option(roll,"failure_next","Échec",ids)
			_effects(roll,"failure_effects","Effets d’échec")
			_button(row,"Sans dé",func():
				choice.next = roll.success_next
				choice.erase("roll")
				_refresh()
			)
		else:
			_option(choice,"next","Destination",ids)
			_button(row,"Tester un dé",func():
				var dest = choice.get("next",ids.front())
				choice.roll = {"dice":"1d20","difficulty":10,"success_next":dest,"failure_next":dest}
				choice.erase("next")
				_refresh()
			)


func _combat() -> void:
	var duel: Dictionary = draft.combat
	_tab("Combat")
	_text(duel,"player_name","Joueur")
	_text(duel,"enemy_name","Adversaire")
	_text(duel,"opening","Ouverture")
	_num(duel,"enemy_skill","Habileté adverse",6,0,9999)
	_num(duel,"enemy_stamina","Endurance adverse",9,1,9999)
	_text(duel,"player_skill_var","Variable habileté")
	_text(duel,"player_stamina_var","Variable endurance")
	_text(duel,"player_luck_var","Variable chance")
	_option(duel,"victory_next","Victoire",ids)
	_option(duel,"defeat_next","Défaite",ids)
	for key in ["background","player_portrait","enemy_portrait","damage_effect","artwork"]:
		_media(duel,key,{"background":"Décor","player_portrait":"Joueur","enemy_portrait":"Adversaire","damage_effect":"Impact","artwork":"Image complète"}[key])
	_button(_row("Retirer le duel"),"Revenir au passage",func():
		if not draft.has("next"):
			draft.next = duel.victory_next
		draft.erase("combat")
		_refresh()
	)


func _effects(obj: Dictionary, key: String, label: String) -> void:
	_button(_row(label),"+ Effet",func():
		if not obj.has(key):
			obj[key] = []
		obj[key].append({"op":"set","var":"","value":0})
		_refresh()
	)
	for effect in obj.get(key,[]):
		_option(effect,"op","Opération",["set","add","sub"])
		_text(effect,"var","Variable ou objet")
		var edit := _text(effect,"value","Valeur",true)
		_button(edit.get_parent(),"Retirer",func():
			obj[key].erase(effect)
			_refresh()
		)


func _condition(owner, key, depth := 0) -> void:
	var prefix := "    ".repeat(depth)
	if owner is Dictionary and not owner.has(key):
		_button(_row(prefix+"Condition"),"Ajouter",func():
			owner[key] = {"flag":""}
			_refresh()
		)
		return
	var cond: Dictionary = owner[key]
	var row := _row(prefix+"Condition")
	var types := ["flag","var","and","or","not"]
	var type := OptionButton.new()
	row.add_child(type)
	for k in types:
		type.add_item(k)
		if cond.has(k):
			type.select(type.item_count-1)
	type.item_selected.connect(func(i):
		match types[i]:
			"flag": owner[key] = {"flag":""}
			"var": owner[key] = {"var":"","op":"gte","value":1}
			"not": owner[key] = {"not":{"flag":""}}
			_: owner[key] = {types[i]:[{"flag":""}]}
		_refresh()
	)
	if owner is Array or key != "not":
		_button(row,"Retirer",func():
			if owner is Array:
				owner.remove_at(key)
			else:
				owner.erase(key)
			_refresh()
		)
	if cond.has("flag"):
		_text(cond,"flag",prefix+"Drapeau")
	elif cond.has("var"):
		_text(cond,"var",prefix+"Variable")
		_option(cond,"op",prefix+"Comparaison",["eq","neq","gt","gte","lt","lte"])
		_text(cond,"value",prefix+"Valeur",true)
	elif cond.has("not"):
		_condition(cond,"not",depth+1)
	else:
		var list = cond.get("and",cond.get("or",[]))
		_button(row,"+",func():
			list.append({"flag":""})
			_refresh()
		)
		for i in list.size():
			_condition(list,i,depth+1)

const Catalog = preload("res://scripts/modules/theme_catalog.gd")

func _theme_controls() -> void:
	var packs := Catalog.discover()
	var active := str(draft.get("presentation",Catalog.DEFAULT))
	var row := _row("Thème de lecture")
	var menu := OptionButton.new()
	row.add_child(menu)
	var keys := packs.keys()
	for id in keys:
		var entry = packs[id]
		menu.add_item(entry.title + "  ·  " + entry.author + "  v" + entry.version)
	menu.select(keys.find(active))
	menu.item_selected.connect(func(i):
		draft.presentation = keys[i]
		_refresh()
	)
	if not packs.has(active):
		_heading("Thème indisponible — " + active)
		return
	var pack = packs[active]
	if not draft.has("theme_options"):
		draft.theme_options = {}
	var style := Catalog.overrides(draft,active)
	draft.theme_options[active] = style
	var defaults: Dictionary = pack.defaults
	_button(row,"Réinitialiser ce thème",func():
		draft.theme_options[active] = {}
		_refresh()
	)
	var box := CheckButton.new()
	box.button_pressed = style.get("animate",defaults.get("animate",true))
	box.toggled.connect(func(on): style.animate = on)
	_row("Animations").add_child(box)
	_num(style,"duration","Durée en secondes",defaults.get("duration",0.94),0.2,2,0.01)
	_num(style,"font_size","Taille du récit",defaults.get("font_size",27),16,44)
	for key in pack.colors:
		_color(style,key,pack.colors[key],defaults.get(key,"ffffff"))
	if pack.allow_paper:
		_media(style,"paper","Fond du grimoire")
	_heading("Créer une variante dans le projet")
	var name_field := _input_field(_row("Identifiant unique"),"")
	var title_field := _input_field(_row("Nom du thème"),"")
	var author_field := _input_field(_row("Auteur"),"")
	_button(_row("Écriture immédiate"),"Créer le dossier du thème",func():
		_create_variant(pack,style,name_field.text.strip_edges(),title_field.text.strip_edges(),author_field.text.strip_edges())
	)


func _create_variant(base: Resource, style: Dictionary, id: String, title_text: String, author: String) -> void:
	if not id.is_valid_ascii_identifier() or title_text.is_empty():
		notice.text = "Indiquez un identifiant sans espaces ni accents et un nom."
		return
	var dir := Catalog.ROOT + "pack_" + id.to_lower()
	for key in Catalog.discover():
		if key.to_lower() == id.to_lower():
			notice.text = "Identifiant déjà utilisé."
			return
	if DirAccess.dir_exists_absolute(dir) or DirAccess.make_dir_absolute(dir) != OK:
		notice.text = "Dossier déjà présent ou inaccessible."
		return
	var variant := base.duplicate()
	variant.id = id
	variant.title = title_text
	variant.author = author
	variant.version = "1.0"
	variant.defaults = base.defaults.duplicate(true)
	variant.defaults.merge(style,true)
	if ResourceSaver.save(variant,dir + "/pack.tres") != OK:
		notice.text = "Impossible d’enregistrer la variante."
		return
	EditorInterface.get_resource_filesystem().scan()
	draft.presentation = id
	notice.text = "Variante créée dans " + dir + ". Enregistrez pour l’utiliser dans cette histoire."
	_refresh()
