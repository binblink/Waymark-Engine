@tool
extends HBoxContainer

signal insert_scene(file: String, scene: Dictionary)
signal remove_scene(id: String)

const Routes = preload("res://addons/story_editor/routes.gd")
var create := Button.new()
var clone := Button.new()
var remove := Button.new()
var files := {}
var active := ""
var current := ""
var start := ""


func _ready() -> void:
	for button in [create, clone, remove]:
		add_child(button)
	create.text = "Nouvelle"
	clone.text = "Dupliquer"
	remove.text = "Supprimer"
	create.pressed.connect(_form.bind(false))
	clone.pressed.connect(_form.bind(true))
	remove.pressed.connect(_confirm_delete)


func update_state(data: Dictionary, file: String, id: String, entry: String, locked: bool) -> void:
	files = data
	current = file
	active = id
	start = entry
	create.disabled = locked or files.is_empty()
	clone.disabled = create.disabled or active.is_empty()
	remove.disabled = clone.disabled


func _lookup(id: String) -> Dictionary:
	for doc in files.values():
		for scene in doc.scenes:
			if scene is Dictionary and scene.get("id") == id:
				return scene
	return {}


func _form(copy: bool) -> void:
	var dialog := ConfirmationDialog.new()
	add_child(dialog)
	dialog.title = "Dupliquer la scène" if copy else "Nouvelle scène"
	dialog.ok_button_text = "Dupliquer" if copy else "Créer"
	dialog.dialog_hide_on_ok = false
	var box := VBoxContainer.new()
	dialog.add_child(box)
	var identifier := LineEdit.new()
	identifier.placeholder_text = "Identifiant unique, ex. terminal_01"
	if copy:
		identifier.text = active + "_copie"
	var file := OptionButton.new()
	for name in files:
		file.add_item(name)
		if current == name:
			file.select(file.item_count-1)
	var kind := OptionButton.new()
	kind.add_item("Passage → scène suivante")
	kind.add_item("Fin · victoire")
	kind.add_item("Fin · défaite")
	var destination := OptionButton.new()
	for doc in files.values():
		for scene in doc.scenes:
			if scene is Dictionary and scene.has("id"):
				destination.add_item(scene.id)
				if scene.id == active:
					destination.select(destination.item_count-1)
	if destination.item_count == 0:
		kind.select(1)
		kind.set_item_disabled(0,true)
	var error := Label.new()
	error.modulate = Color("ff947c")
	for control in [identifier,file,kind,destination,error]:
		box.add_child(control)
	kind.visible = not copy
	destination.visible = not copy and kind.selected == 0
	kind.item_selected.connect(func(i): destination.visible = i == 0)
	dialog.confirmed.connect(func():
		var id := identifier.text.strip_edges()
		if not id.is_valid_identifier():
			error.text = "Utilisez des lettres, chiffres et _ sans chiffre initial."
			return
		if not _lookup(id).is_empty():
			error.text = "Cet identifiant existe déjà dans le scénario."
			return
		var scene := {"id":id}
		if copy:
			scene = _lookup(active).duplicate(true)
			scene.id = id
			for port in Routes.outputs(scene):
				if port.data.get(port.key) == active:
					port.data[port.key] = id
		elif kind.selected == 0:
			scene.text = ""
			scene.next = destination.get_item_text(destination.selected)
		else:
			scene["end"] = {"type":"victory" if kind.selected == 1 else "death", "title":"Fin"}
		insert_scene.emit(file.get_item_text(file.selected), scene)
		dialog.hide()
	)
	dialog.visibility_changed.connect(func():
		if not dialog.visible:
			dialog.queue_free()
	)
	dialog.popup_centered(Vector2i(440,230))
	identifier.grab_focus()
	identifier.select_all()


func blockers(id: String) -> PackedStringArray:
	var refs := PackedStringArray()
	if id == start:
		refs.append("Départ de l’histoire")
	for doc in files.values():
		for scene in doc.scenes:
			if not scene is Dictionary or scene.get("id") == id:
				continue
			for port in Routes.outputs(scene):
				if port.data.get(port.key) == id:
					refs.append("%s · %s" % [scene.id, port.title])
	return refs


func _confirm_delete() -> void:
	var refs := blockers(active)
	var dialog: AcceptDialog
	if refs.is_empty():
		dialog = ConfirmationDialog.new()
		dialog.title = "Supprimer la scène"
		dialog.dialog_text = "Supprimer « %s » de %s ?\nLa suppression prendra effet à l’enregistrement." % [active,current]
		dialog.ok_button_text = "Supprimer"
		dialog.confirmed.connect(remove_scene.emit.bind(active))
	else:
		dialog = AcceptDialog.new()
		dialog.title = "Scène encore utilisée"
		dialog.dialog_text = "Redirigez d’abord ces liens vers une autre scène.\n\n" + "\n".join(refs)
	add_child(dialog)
	dialog.visibility_changed.connect(func():
		if not dialog.visible:
			dialog.queue_free()
	)
	dialog.popup_centered()
