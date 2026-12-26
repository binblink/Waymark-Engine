class_name ScratchMark
extends Control

## A swept blade with a short-lived hot edge and trailing flecks.
var critical := false
var intensity := 0.3
var _angle := 0.0
var _random := RandomNumberGenerator.new()
var _seed := 0
var direction := 1.0
var age := 0.0:
	set(value):
		age = value
		queue_redraw()

@onready var _texture_rect: TextureRect = $TextureRect

var custom_texture: Texture2D:
	set(value):
		custom_texture = value
		if is_inside_tree():
			_apply_mode()


func prepare(power: float, is_critical: bool) -> void:
	intensity = power
	critical = is_critical
	_seed = _random.randi()
	_angle = _random.randf_range(-0.31,0.31)


func _ready() -> void:
	_apply_mode()


func _apply_mode() -> void:
	_texture_rect.texture = custom_texture
	_texture_rect.visible = custom_texture != null
	queue_redraw()


func _draw() -> void:
	if custom_texture or age >= 1.0:
		return
	var center := size * 0.5
	var tip := 1.0 - pow(1.0 - minf(age * 4.5,1.0),3.0)
	var tail := maxf(0.0,age-0.28)
	var fade := 1.0 - smoothstep(0.24,0.96,age)
	for layer in 4:
		var tint: Color = [Color("41101b"),Color("991e16"),Color("ff9c40"),Color("fff6ce")][layer]
		tint.a = fade * (1.0 if layer < 2 else pow(1.0-age,4.0))
		var width: float = [9.0,6.0,4.0,1.65][layer] * (0.55+intensity)
		for i in 36:
			var u := lerpf(tail,tip,i/36.0)
			var v := lerpf(tail,tip,(i+1)/36.0)
			var weight := sin(PI*u) * (1.0 - 0.2*sin(17.0*u))
			draw_line(center+_arc(u),center+_arc(v),tint,maxf(0.4,width*weight),true)
	var rng := RandomNumberGenerator.new()
	rng.seed = _seed
	if critical:
		var shine := center+_arc(tip)
		for j in 4:
			var ray := Vector2.from_angle(PI*j/4.0)*fade*fade*(62 if j%2==0 else 24)
			draw_line(shine-ray,shine+ray,Color(1.0,0.91,0.57,fade),2.6,true)
	for i in int(10+intensity*42):
		var u := rng.randf_range(0.21,0.84)
		var velocity := Vector2(direction*rng.randf_range(25,160),rng.randf_range(-124,72))
		var radius := rng.randf_range(0.6,2.4)
		var elapsed := maxf(0.0,age-u*0.15)
		if elapsed <= 0.0:
			continue
		var point := center + _arc(u) + velocity*elapsed + Vector2.DOWN*84*elapsed*elapsed
		var tint := Color("ffcb75") if i%3 == 0 and intensity > 0.26 else Color("8c1715")
		tint.a = fade
		draw_line(point,point-velocity*0.056*fade,tint,radius,true)


func _arc(u: float) -> Vector2:
	var arc := Vector2(direction*(u-0.5)*214.0, (u-0.5)*154.0-32.0*sin(PI*u))
	return arc.rotated(_angle)*(0.58+0.57*intensity)
