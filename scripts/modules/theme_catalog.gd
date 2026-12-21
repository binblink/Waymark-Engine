@tool
extends RefCounted

const Pack = preload("res://scripts/modules/theme_pack.gd")
const ROOT := "res://themes/"
const DEFAULT := "Grimoire"

static func discover() -> Dictionary:
	var packs := {}
	var dirs := ResourceLoader.list_directory(ROOT)
	dirs.sort()
	for dir in dirs:
		if not dir.ends_with("/"):
			continue
		var path := ROOT + dir + "pack.tres"
		if not ResourceLoader.exists(path):
			continue
		var pack = load(path)
		if not pack is Pack or pack.api != 1 or not pack.id.is_valid_identifier() or pack.title.is_empty() or not pack.skin or not pack.skin.layout_scene:
			push_warning("Thème incompatible ou incomplet " + path)
			continue
		if packs.has(pack.id):
			push_warning("Identifiant de thème en double " + pack.id)
			continue
		packs[pack.id] = pack
	return packs


static func overrides(settings: Dictionary, id: String) -> Dictionary:
	var saved: Dictionary = settings.get("theme_options", {})
	if saved.has(id):
		return saved[id].duplicate(true)
	var legacy := {}
	if id in ["Grimoire","Terminal"]:
		for key in ["animate","duration","font_size","paper","ink","button_color","terminal_color"]:
			if settings.has(key):
				legacy[key] = settings[key]
	return legacy


static func apply(view: Book, settings: Dictionary) -> void:
	var packs := discover()
	var id := str(settings.get("presentation", DEFAULT))
	if not packs.has(id):
		push_warning("Thème absent " + id + ". Affichage de secours.")
		id = DEFAULT
	if not packs.has(id):
		return
	var pack: Pack = packs[id]
	var style := pack.defaults.duplicate(true)
	style.merge(overrides(settings,id),true)
	var skin := pack.skin.duplicate() as BookTheme
	if pack.allow_paper and style.get("paper","") != "":
		var image := StoryArt.texture(style.paper,settings.get("variables",{}))
		if image:
			skin.background = image
	skin.text_color = Color.from_string(style.get("ink",""),skin.text_color)
	view.set_theme_resource(skin)
	view.configure(style)
