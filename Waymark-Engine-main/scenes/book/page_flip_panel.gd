class_name PageFlipPanel
extends Control

## One live spread and one frozen spread. The recto is the old right page,
## the verso is the new left page. The spine stays fixed during the turn.
signal flip_finished

@export var enabled := true
@export_range(0.2, 2.0) var duration := 0.94

@onready var _verso: BackBufferCopy = $Verso
@onready var _leaf: MeshInstance2D = $Leaf
@onready var _shadow: TextureRect = $Shadow
static var reduced_motion := false
var turning := false
var _turn: Tween


func _ready() -> void:
	_leaf.mesh = _paper_grid()
	resized.connect(_sync_rect)


func get_content_root() -> Control:
	return $ContentRoot


# Both sides use the same screen rectangle, including any letterboxing.
func _screen_rect() -> Rect2i:
	var rect := get_global_transform_with_canvas() * Rect2(Vector2.ZERO, size)
	return Rect2i(rect.position.round(), rect.size.round())


func _sync_rect() -> void:
	var rect := _screen_rect()
	_leaf.material.set_shader_parameter("page_rect", Vector4(rect.position.x, rect.position.y, rect.size.x, rect.size.y))


func flip(update_content: Callable) -> void:
	if turning:
		cancel()
	turning = true
	if enabled and reduced_motion and DisplayServer.get_name() != "headless":
		update_content.call()
		$ContentRoot.modulate.a = .45
		_turn = create_tween()
		_turn.tween_property($ContentRoot,"modulate:a",1.,.16)
		_turn.tween_callback(_finish)
		return
	if enabled and DisplayServer.get_name() != "headless":
		var screen := get_viewport().get_texture().get_image()
		var rect := _screen_rect()
		if screen and rect.has_area() and Rect2i(Vector2i.ZERO, screen.get_size()).encloses(rect):
			var snapshot := ImageTexture.create_from_image(screen.get_region(rect))
			_shadow.texture = snapshot
			_leaf.texture = snapshot
			_sync_rect()
			_set_progress(0)
			_verso.show()
			_leaf.show()
			_shadow.show()
	update_content.call()
	if not enabled or not _leaf.visible:
		_finish()
		return
	_turn = create_tween()
	_turn.tween_method(_set_progress, 0.0, 1.0, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_turn.tween_callback(_finish)


func cancel() -> void:
	if _turn:
		_turn.kill()
	_finish()


func _set_progress(progress: float) -> void:
	_shadow.material.set_shader_parameter("progress", progress)
	_leaf.material.set_shader_parameter("progress", progress)


func _finish() -> void:
	$ContentRoot.modulate.a = 1.
	_leaf.hide()
	_shadow.hide()
	_shadow.texture = null
	_leaf.texture = null
	_verso.hide()
	turning = false
	flip_finished.emit()


func _paper_grid() -> ArrayMesh:
	# Strip order runs from the bound edge to the free edge. As the page
	# lifts, the nearer strips cover the farther ones on both sides.
	const COLS := 96
	const ROWS := 24
	var vertices := PackedVector2Array()
	var uvs := PackedVector2Array()
	var indices := PackedInt32Array()
	for col in COLS + 1:
		for row in ROWS + 1:
			var uv := Vector2(float(col) / COLS, float(row) / ROWS)
			vertices.append(Vector2(800, 27) + uv * Vector2(612, 782))
			uvs.append(uv)
			if col < COLS and row < ROWS:
				var a := col * (ROWS + 1) + row
				var b := a + ROWS + 1
				indices.append_array(PackedInt32Array([a,b,b+1, a,b+1,a+1]))
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_INDEX] = indices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return mesh
