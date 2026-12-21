extends TextureRect

# Local +Y points to the apex of each triangular face, +Z points out.
# The inverse frame turns that numbered face squarely toward the camera.
var orientations: Array[Basis] = []
var gem := MeshInstance3D.new()
var surface := ShaderMaterial.new()
var view := SubViewport.new()

class Numerals extends Node2D:
	func _draw() -> void:
		var font := preload("res://assets/fonts/EBGaramond-Bold.ttf")
		for i in 20:
			var p := Vector2(i%5,floori(i/5.0))*256
			var pt := 139 if i < 9 else 122
			draw_string(font,p+Vector2(0,128+pt*0.30),str(i+1),HORIZONTAL_ALIGNMENT_CENTER,256,pt)
			if i in [5,8]:
				draw_line(p+Vector2(108,192),p+Vector2(148,192),Color.WHITE,5)
		var center := Vector2(128,1152)
		for j in 8:
			var axis := Vector2.from_angle(PI*j/4)
			var side := axis.orthogonal()
			var tip := 77 if j%2 == 0 else 47
			draw_colored_polygon(PackedVector2Array([center,center+axis*17+side*11,center+axis*tip,center+axis*17-side*11]),Color.WHITE)

func _ready() -> void:
	mouse_filter = MOUSE_FILTER_IGNORE
	expand_mode = EXPAND_IGNORE_SIZE
	size = Vector2(204,204)
	position = Vector2(-22,-22)
	pivot_offset = size/2
	var atlas := SubViewport.new()
	atlas.size = Vector2i(1280,1280)
	atlas.transparent_bg = true
	atlas.disable_3d = true
	atlas.render_target_update_mode = SubViewport.UPDATE_ONCE
	add_child(atlas)
	atlas.add_child(Numerals.new())
	view.size = Vector2i(512,512)
	view.transparent_bg = true
	view.own_world_3d = true
	view.msaa_3d = Viewport.MSAA_4X
	add_child(view)
	var camera := Camera3D.new()
	camera.position.z = 4.35
	camera.fov = 29
	view.add_child(camera)
	surface.shader = preload("res://scenes/dice/engraved_die.gdshader")
	surface.set_shader_parameter("glyphs",atlas.get_texture())
	gem.mesh = icosahedron()
	gem.material_override = surface
	view.add_child(gem)
	texture = view.get_texture()

func icosahedron() -> ArrayMesh:
	var vertices: Array[Vector3] = []
	for i in [-1,1]:
		for j in [-1,1]:
			var v := Vector3(0,i,j*1.618034)
			vertices.append_array([v,Vector3(v.z,v.x,v.y),Vector3(v.y,v.z,v.x)])
	var mesh := SurfaceTool.new()
	mesh.begin(Mesh.PRIMITIVE_TRIANGLES)
	var faces := {}
	var pairs := [20,7,13,2,16,12,6,18,10,17]
	orientations.resize(20)
	for i in vertices.size():
		for j in i:
			for k in j:
				var a := vertices[i]
				var b := vertices[j]
				var c := vertices[k]
				if maxf(a.distance_to(b),maxf(b.distance_to(c),c.distance_to(a))) > 2.01: continue
				var normal := (a+b+c).normalized()
				var up := (a-(a+b+c)/3).normalized()
				var right := up.cross(normal)
				var frame := Basis(right,up,normal)
				# Opposite faces add up to 21.
				var key := Vector3i((normal*100).round())
				var number: int = faces[key] if faces.has(key) else pairs.pop_front()
				faces[-key] = 21-number
				orientations[number-1] = frame.transposed()
				for vertex: Vector3 in [a,b,c]:
					mesh.set_normal(normal)
					mesh.set_uv(Vector2(vertex.dot(right),vertex.dot(up))/2)
					mesh.set_uv2(Vector2(number-1,0))
					mesh.add_vertex(vertex.normalized())
	return mesh.commit()

func pose(frame: Basis) -> void:
	gem.basis = frame
	view.render_target_update_mode = SubViewport.UPDATE_ONCE
