extends RefCounted

static func extent(image: Texture2D) -> Vector2:
	var pixels := image.get_size()
	return pixels * minf(480.0/pixels.x,720.0/pixels.y) / Vector2(1280,720)

static func make(landscape: Texture2D, enemy: Texture2D, hunter: Texture2D = null) -> ShaderMaterial:
	var mat := ShaderMaterial.new()
	mat.shader = preload("res://scenes/combat/engraving.gdshader")
	mat.set_shader_parameter("landscape",landscape)
	mat.set_shader_parameter("enemy",enemy)
	mat.set_shader_parameter("enemy_size",extent(enemy))
	if hunter:
		mat.set_shader_parameter("hunter",hunter)
		mat.set_shader_parameter("hero_size",extent(hunter))
		mat.set_shader_parameter("moving",true)
	return mat
