class_name StoryArt
extends RefCounted

## Resolve at scene entry. The dictionaries held by StoryLoader stay reusable.
static func texture(source: Variant, vars: Dictionary) -> Texture2D:
	if source == null or source == "":
		return null
	if not source is String:
		push_warning("Image attendue sous forme de chemin ou de {variable}.")
		return null
	var path := EffectRunner.apply_templates(source, vars)
	if path.begins_with("@"):
		path = StoryLoader.settings.get("library", {}).get(path.substr(1), {}).get("path", "")
	if path.is_empty():
		return null
	if path.begins_with("res://") and ResourceLoader.exists(path, "Texture2D"):
		var image := load(path) as Texture2D
		if image:
			return image
	push_warning("Image du scénario introuvable ou variable non définie : %s" % path)
	return null
