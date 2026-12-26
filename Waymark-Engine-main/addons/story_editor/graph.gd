@tool
extends GraphEdit

signal inspect(id: String)
signal redirect(id: String, port: Dictionary, destination: String)

const Routes = preload("res://addons/story_editor/routes.gd")
const POSITION_FILE := "res://.godot/waymark_graph.cfg"
var positions := ConfigFile.new()
var entries := {}
var ids := {}
var selected_id := ""
var start := ""


func _ready() -> void:
	positions.load(POSITION_FILE)
	connection_request.connect(_connect_route)
	node_selected.connect(_picked)
	end_node_move.connect(_remember)
	zoom = 0.8
	minimap_enabled = false
	custom_minimum_size = Vector2(310, 280)


func rebuild(files: Dictionary) -> void:
	clear_connections()
	for entry in entries.values():
		remove_child(entry.node)
		entry.node.queue_free()
	entries.clear()
	ids.clear()
	var manifest = JSON.parse_string(FileAccess.get_file_as_string("res://story/story.json"))
	start = str(manifest.get("start_scene","")) if manifest is Dictionary else ""
	for file in files:
		for scene in files[file].scenes:
			if not scene is Dictionary or not scene.get("id") is String or entries.has(scene.id):
				continue
			var node := GraphNode.new()
			node.name = "Scene%d" % entries.size()
			node.title = ("▶ " if scene.id == start else "") + scene.id
			node.tooltip_text = file
			node.custom_minimum_size.x = 270
			var ports := Routes.outputs(scene)
			entries[scene.id] = {"node":node,"ports":ports,"scene":scene}
			ids[node.name] = scene.id
			add_child(node)
			_rows(node, ports, scene)
	layout_nodes(false)
	draw_routes()


func _rows(node: GraphNode, ports: Array, scene: Dictionary) -> void:
	for i in maxi(1,ports.size()):
		var label := Label.new()
		label.custom_minimum_size = Vector2(238,26)
		label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		label.mouse_filter = Control.MOUSE_FILTER_PASS
		node.add_child(label)
		var color := Color.WHITE
		if ports.is_empty():
			label.text = "Fin" if scene.has("end") else "Sans sortie"
		else:
			color = ports[i].color
			label.text = ports[i].title
		node.set_slot(i, i==0, 0, Color.WHITE, not ports.is_empty(), 0, color)


func draw_routes() -> void:
	clear_connections()
	for id in entries:
		var entry: Dictionary = entries[id]
		entry.ports = Routes.outputs(entry.scene)
		for index in entry.ports.size():
			var port: Dictionary = entry.ports[index]
			var dest := str(port.data.get(port.key,""))
			var label: Label = entry.node.get_child(index)
			label.text = port.title
			label.tooltip_text = "%s → %s" % [port.title, dest if dest else "À relier"]
			label.modulate = Color.WHITE if entries.has(dest) else Color("ff826d")
			if entries.has(dest):
				connect_node(entry.node.name,index,entries[dest].node.name,0)


func layout_nodes(reset := true) -> void:
	var depths := {}
	var y := 30.0
	for root in [start] + entries.keys():
		if not entries.has(root) or depths.has(root):
			continue
		var queue := [root]
		depths[root] = 0
		var rows := {}
		var bottom := y
		while not queue.is_empty():
			var id = queue.pop_front()
			var level: int = depths[id]
			var entry: Dictionary = entries[id]
			var pos := Vector2(35 + level*365, rows.get(level,y))
			if not reset:
				pos = positions.get_value("nodes",id,pos)
			entry.node.position_offset = pos
			rows[level] = pos.y + 120 + 40*entry.ports.size()
			bottom = maxf(bottom, rows[level])
			for port in entry.ports:
				var dest = port.data.get(port.key)
				if entries.has(dest) and not depths.has(dest):
					depths[dest] = level+1
					queue.append(dest)
		y = bottom + 65
	if reset:
		_remember()
		focus_scene(selected_id)


func _remember() -> void:
	for id in entries:
		positions.set_value("nodes", id, entries[id].node.position_offset)
	positions.save(POSITION_FILE)


func focus_scene(id: String, center := true) -> void:
	if not entries.has(id):
		return
	selected_id = id
	var node: GraphNode = entries[id].node
	set_selected(node)
	if center:
		scroll_offset = node.position_offset * zoom - Vector2(32,55)


func _picked(node: Node) -> void:
	if ids.has(node.name) and ids[node.name] != selected_id:
		inspect.emit(ids[node.name])


func _connect_route(source: StringName, index: int, target: StringName, _input: int) -> void:
	if ids.has(source) and ids.has(target):
		var id: String = ids[source]
		redirect.emit(id, entries[id].ports[index], ids[target])
