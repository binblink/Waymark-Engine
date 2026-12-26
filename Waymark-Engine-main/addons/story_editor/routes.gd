@tool
extends RefCounted

# A port points to the exact field it edits, regardless of scene renderer.
static func outputs(scene: Dictionary) -> Array:
	var ports := []
	if scene.get("end") != null:
		return ports
	if scene.get("combat") is Dictionary:
		_add(ports, scene.combat, "victory_next", "Victoire", Color("6cdda5"))
		_add(ports, scene.combat, "defeat_next", "Défaite", Color("ff8880"))
		return ports
	var choices = scene.get("choices", [])
	if not choices is Array:
		return ports
	for i in choices.size():
		var choice = choices[i]
		if not choice is Dictionary:
			continue
		var title := "%d · %s" % [i+1, choice.get("text", "Choix")]
		if choice.get("roll") is Dictionary:
			_add(ports, choice.roll, "success_next", "Réussite · "+title, Color("6cdda5"))
			_add(ports, choice.roll, "failure_next", "Échec · "+title, Color("ff8880"))
		else:
			_add(ports, choice, "next", title, Color("83caff"))
	if choices.is_empty() or scene.has("next"):
		_add(ports, scene, "next", "Suite" if choices.is_empty() else "Repli", Color("ffce79"))
	return ports


static func _add(ports: Array, owner: Dictionary, key: String, title: String, color: Color) -> void:
	ports.append({"data":owner, "key":key, "title":title, "color":color})
