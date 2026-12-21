extends Control

const GOLD := Color("dcb371")
const BLADES := preload("res://assets/combat/blades.svg")

func _draw() -> void:
	var center := size.x * 0.5
	draw_texture_rect(BLADES,Rect2(center-34,34,68,68),false)
	for side in [-1,1]:
		var origin := Vector2(center,68)
		draw_set_transform(origin,0,Vector2(side,1))
		_rule(49,141,0)
		_diamond(Vector2(49,0),4,7)
		_rule(0,566,591-68)
		_diamond(Vector2(566,523),4,4)
	draw_set_transform(Vector2.ZERO)
	_diamond(Vector2(center,591),11,11)
	_diamond(Vector2(center,591),6,6)
	for side in [-1,1]:
		_diamond(Vector2(center+side*22,591),4,4)
		_diamond(Vector2(center+side*37,591),2,2)


func _rule(x1: float, x2: float, y: float) -> void:
	draw_line(Vector2(x1,y),Vector2(x2,y),Color(GOLD,0.64),1.2,true)


func _diamond(p: Vector2, w: float, h: float) -> void:
	var points := PackedVector2Array([p+Vector2(-w,0),p+Vector2(0,-h),p+Vector2(w,0),p+Vector2(0,h),p+Vector2(-w,0)])
	draw_colored_polygon(points,Color("131312") if w>7 else GOLD)
	draw_polyline(points,GOLD,1,true)
