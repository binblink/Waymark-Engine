extends Control

# Decorations live below real buttons so labels, focus and hit areas stay native.
const INK := Color("502818")
var fresh := false
var rule := false

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _draw() -> void:
	if rule:
		var mid := size.x/2
		for side in [-1,1]:
			draw_line(Vector2(mid+side*13,0), Vector2(mid+side*148,0), Color("8c512c99"),1.4,true)
			draw_circle(Vector2(mid+side*15,0),2.3,INK)
		draw_colored_polygon(PackedVector2Array([Vector2(mid-6,0),Vector2(mid,-5),Vector2(mid+6,0),Vector2(mid,5)]),INK)
		return
	if fresh:
		feather(Vector2(21,size.y/2))

func feather(center: Vector2) -> void:
	draw_set_transform(center,-.17)
	var ink := Color("802712")
	var points := PackedVector2Array([Vector2(-6,8),Vector2(-6,-2),Vector2(-3,-8),Vector2(-2,-4),Vector2(-1,-10),Vector2(5,-15),Vector2(13,-18),Vector2(11,-9),Vector2(6,-6),Vector2(10,-6),Vector2(6,1),Vector2(1,3),Vector2(4,4),Vector2(-6,9)])
	draw_colored_polygon(points,ink)
	draw_line(Vector2(-12,16),Vector2(7,-12),ink,2,true)
	draw_line(Vector2(-6,7),Vector2(8,-13),Color("ffd888"),1,true)
	draw_set_transform(Vector2.ZERO)
