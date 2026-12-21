@tool
extends EditorPlugin

var panel

func _enter_tree() -> void:
	panel = preload("res://addons/story_editor/editor.gd").new()
	add_control_to_bottom_panel(panel, "Story Editor")


func _exit_tree() -> void:
	if is_instance_valid(panel):
		remove_control_from_bottom_panel(panel)
		panel.queue_free()


func _get_unsaved_status(for_scene: String) -> String:
	if for_scene.is_empty() and panel != null and panel.dirty:
		return "Story Editor — modifications non enregistrées."
	return ""


func _save_external_data() -> void:
	if panel != null and panel.dirty:
		panel.save()
