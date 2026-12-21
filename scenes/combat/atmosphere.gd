extends Control

## Draw the scene's perimeter independently of the 16:9 play area.
const GOLD := Color("d9b469")
var _clock := 0.0

func _process(delta: float) -> void:
	if not is_visible_in_tree():
		return
	_clock += delta
	queue_redraw()


func _draw() -> void:
	var unit := minf(size.x/1280,size.y/720)
	var margin := 16*unit
	draw_rect(Rect2(Vector2.ONE*margin,size-Vector2.ONE*margin*2),Color(GOLD,0.6),false,unit,true)
	for sx in [1,-1]:
		for sy in [1,-1]:
			var corner := Vector2(0 if sx==1 else size.x,0 if sy==1 else size.y)
			draw_set_transform(corner,0,Vector2(sx,sy)*unit)
			draw_polyline(PackedVector2Array([Vector2(12,101),Vector2(12,33),Vector2(33,12),Vector2(101,12)]),GOLD,1.5,true)
			draw_polyline(PackedVector2Array([Vector2(22,76),Vector2(22,47),Vector2(47,22),Vector2(76,22)]),GOLD,1.0,true)
			draw_colored_polygon(PackedVector2Array([Vector2(23,23),Vector2(35,28),Vector2(45,45),Vector2(28,35)]),GOLD)
			draw_colored_polygon(PackedVector2Array([Vector2(12,12),Vector2(20,16),Vector2(16,20)]),GOLD)
			for i in [51,60,67]:
				draw_circle(Vector2(i,16),2 if i==51 else 1.4,GOLD)
				draw_circle(Vector2(16,i),2 if i==51 else 1.4,GOLD)
	draw_set_transform(Vector2.ZERO)
	for i in 55:
		var cycle := fposmod(_clock*(0.05+0.013*(i%9))+i*0.417,1.0)
		var x := fposmod(i*0.618,1.0)
		var pos := Vector2(size.x*x+sin(cycle*6+i)*16*unit, (0.78-cycle*0.72)*size.y)
		var glow := Color("ffd086") if x>0.42 else Color("adfff1")
		glow.a = sin(cycle*PI) * (0.43+0.33*sin(i+cycle*11))
		var radius := unit*(0.65+0.26*(i%5))
		draw_circle(pos,radius,glow,true,-1,true)
		draw_circle(pos,radius*3.0,Color(glow,glow.a*0.16),true,-1,true)
