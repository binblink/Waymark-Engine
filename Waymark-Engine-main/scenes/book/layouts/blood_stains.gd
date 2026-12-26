extends Node2D

# Coordinates in the 1600 × 900 folio. Keep the ink clear of text and actions.
var _pattern := 0
var severity := 0.0
var rng := RandomNumberGenerator.new()

func _init() -> void:
	var pigment := ShaderMaterial.new()
	pigment.shader = preload("res://scenes/book/layouts/blood.gdshader")
	material = pigment

func set_wounds(value: float) -> void:
	_pattern = rng.randi()
	severity = clampf(value,0.0,1.0)
	queue_redraw()

func _draw() -> void:
	if severity <= 0.0:
		return
	rng.seed = _pattern
	_spatter(Vector2(rng.randf_range(1220,1300),rng.randf_range(682,699)),Vector2(-1,0.09),8+severity*27)
	if severity >= 0.25:
		_spatter(Vector2(865,rng.randf_range(456,483)),Vector2(1,0.25),6+severity*18)
	if severity >= 0.55:
		_spatter(Vector2(rng.randf_range(290,330),rng.randf_range(580,620)),Vector2(0.65,-0.72),severity*42)
		# Thumb along the outer margin, clear of the writing.
		var center := Vector2(1358,rng.randf_range(415,470))
		_drop(center,32,1.52,rng.randf_range(-1.48,-1.13),true)

func _spatter(center: Vector2, axis: Vector2, radius: float) -> void:
	_drop(center,radius,1.18,axis.angle())
	for i in int(9+severity*35):
		var length := radius*rng.randf_range(0.6,4.7)
		var angle := axis.angle()+rng.randfn(0.0,0.53)
		var point := center + Vector2.from_angle(angle)*length
		if point.x > 840 and point.y < 446:
			continue
		if point.x > 1350 or point.y > 728 or point.x < 235:
			continue
		var r := 0.6+radius*0.19*pow(rng.randf(),3)
		_drop(point,r,1.0+length/(4*radius),angle)

func _drop(center: Vector2, radius: float, stretch: float, angle: float, thumb := false) -> void:
	var quad := PackedVector2Array([Vector2(-1,-1),Vector2(1,-1),Vector2(1,1),Vector2(-1,1)])
	var uv := PackedVector2Array([Vector2.ZERO,Vector2.RIGHT,Vector2.ONE,Vector2.DOWN])
	draw_set_transform(center,angle,Vector2(stretch,1)*radius*1.35)
	draw_colored_polygon(quad,Color.RED if thumb else Color.WHITE,uv)
	draw_set_transform(Vector2.ZERO)
