extends Node

## Autoload "StoryLoader". Parses res://story/story.json and every
## res://story/scenes/*.json into plain Dictionaries — matches Maeve's
## dialogue_loader.gd runtime representation (dict-based, no custom
## Resource/Scene class), since that's what the earlier code survey found
## to be the portable part.

const STORY_JSON_PATH := "res://story/story.json"
const SCENES_DIR := "res://story/scenes"

var _title := ""
var _start_scene := ""
var _initial_vars: Dictionary = {}
var settings: Dictionary = {}
var _scenes: Dictionary = {}
var _load_errors: Array[String] = []


func _ready() -> void:
	reload()


func reload() -> void:
	_title = ""
	_start_scene = ""
	_initial_vars = {}
	settings = {}
	_scenes.clear()
	_load_errors.clear()
	_load_story()
	_load_scenes_dir()


func get_title() -> String:
	return _title


func get_start_scene() -> String:
	return _start_scene


func get_initial_vars() -> Dictionary:
	return _initial_vars.duplicate(true)


func has_scene(id: String) -> bool:
	return _scenes.has(id)


func get_scene(id: String) -> Dictionary:
	return _scenes.get(id, {})


func get_all_scenes() -> Dictionary:
	return _scenes


func get_all_scene_ids() -> Array:
	return _scenes.keys()


func get_load_errors() -> Array[String]:
	return _load_errors


func _load_story() -> void:
	var data := _parse_json_file(STORY_JSON_PATH)
	if data.is_empty():
		_load_errors.append("story.json introuvable ou invalide.")
		return
	_title = data.get("title", "")
	settings = data
	_start_scene = data.get("start_scene", "")
	if data.get("variables", {}) is Dictionary:
		_initial_vars = data.get("variables", {})
	else:
		_load_errors.append("story.json : 'variables' doit être un objet JSON.")


func _load_scenes_dir() -> void:
	var dir := DirAccess.open(SCENES_DIR)
	if dir == null:
		_load_errors.append("Dossier %s introuvable." % SCENES_DIR)
		return

	dir.list_dir_begin()
	var file_name := dir.get_next()
	while file_name != "":
		if not dir.current_is_dir() and file_name.ends_with(".json"):
			_load_scenes_from(SCENES_DIR + "/" + file_name)
		file_name = dir.get_next()
	dir.list_dir_end()


func _load_scenes_from(path: String) -> void:
	var data := _parse_json_file(path)
	if not data.has("scenes"):
		_load_errors.append("%s: pas de clé 'scenes'." % path)
		return

	for scene in data["scenes"]:
		var id: String = scene.get("id", "")
		if id == "":
			_load_errors.append("%s: scène sans 'id'." % path)
			continue
		if _scenes.has(id):
			_load_errors.append("ID de scène dupliqué: '%s' (dans %s)." % [id, path])
			continue
		_scenes[id] = scene


func _parse_json_file(path: String) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {}

	var text := file.get_as_text()
	var json := JSON.new()
	var err := json.parse(text)
	if err != OK:
		_load_errors.append("%s: erreur JSON ligne %d: %s" % [path, json.get_error_line(), json.get_error_message()])
		return {}

	var result = json.get_data()
	if result is Dictionary:
		return result
	return {}
