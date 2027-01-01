extends Control
## Bandeau d'alerte : le geste de l'adversaire, puis ce qu'on peut faire.
const GRAS := preload("res://assets/fonts/EBGaramond-Bold.ttf")
var geste := ""
var lesson := false
var reduced := false
var t := -1.0
func _draw() -> void:
	if t < 0.0: return
	var a := smoothstep(0,0.14,t)*(1.0-smoothstep(1.02,1.28,t))
	if a <= 0.0: return
	var y := 330.0; var h := 74.0*smoothstep(0,0.16,t)
	for i in 14:
		draw_rect(Rect2(-40,y-h-i*2.2,1360,(h+i*2.2)*2),Color(0.035,0.008,0.006,0.115*a))
	for s: int in [-1,1]:
		var larg := 640.0*smoothstep(0.02,0.30,t)
		for k in 3: draw_line(Vector2(640-larg,y+s*(h-3)),Vector2(640+larg,y+s*(h-3)),Color(1.0,0.30,0.10,a*[0.16,0.4,1.0][k]),[9.0,4.0,1.6][k],true)
	var choc := 1.0 if reduced else 1.0+0.35*(1.0-smoothstep(0,0.18,t))
	draw_set_transform(Vector2(640,y),0,Vector2.ONE*choc)
	var pt := 45; var lg := GRAS.get_string_size(geste,HORIZONTAL_ALIGNMENT_LEFT,-1,pt).x
	_mot(geste,Vector2(-lg/2,4),pt,Color(1.0,0.90,0.74,a))
	var bas := "Défense ou Esquive" if lesson else "Coup puissant"
	var l2 := GRAS.get_string_size(bas,HORIZONTAL_ALIGNMENT_LEFT,-1,27).x
	_mot(bas,Vector2(-l2/2,44),27,Color(1.0,0.46,0.22,a))
	for s: int in [-1,1]:
		var g := Vector2(s*(lg/2+58),-12); var p := 1.0 if reduced else 1.0+0.12*sin(t*16.0)
		for r in [[27.0,Color(1.0,0.33,0.10,a)],[24.0,Color(0.10,0.02,0.015,a)],[20.0,Color(0.86,0.66,0.36,a)],[18.4,Color(0.16,0.03,0.02,a)]]:
			var k: float = r[0]*p
			draw_colored_polygon(PackedVector2Array([g+Vector2(0,-k),g+Vector2(k*0.86,0),g+Vector2(0,k),g+Vector2(-k*0.86,0)]),r[1])
		_mot("!",g+Vector2(-4.8,10),31,Color(1.0,0.82,0.52,a))
	draw_set_transform(Vector2.ZERO)
func _mot(m: String, p: Vector2, pt: int, c: Color) -> void:
	draw_string_outline(GRAS,p,m,HORIZONTAL_ALIGNMENT_LEFT,-1,pt,8,Color(0.05,0.01,0.01,c.a*0.8))
	draw_string(GRAS,p,m,HORIZONTAL_ALIGNMENT_LEFT,-1,pt,c)
