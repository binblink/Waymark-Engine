extends Control

const DURATION := 1.74
const PLAYBACK_SPEED := 0.5
const GOLD := Color("f5bd61")
const INK := Color("170d0a")
const PAPER := Color("fff0cb")
const FONT := preload("res://assets/fonts/EBGaramond-Bold.ttf")
const Die = preload("res://scenes/dice/engraved_die.gd")
var dice := []
var names: Array[String]
var time := 0.0
var finished := false
# Seconds since the bell reached the hunter's name. Far below zero in other duels.
var echo := -9.0
# The sparks have their own clock when the names stay on screen.
var spark_time := 0.0

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	size = Vector2(1280,720)
	hide()

func begin(left: String, right: String, d20: bool) -> void:
	names = [left,right]
	finished = false
	echo = -9.0
	if d20 and dice.is_empty():
		for i in 2:
			var model := Die.new()
			add_child(model)
			model.surface.set_shader_parameter("obsidian",i==1)
			model.surface.set_shader_parameter("waiting",true)
			dice.append(model)
	for model in dice: model.visible = d20
	show()
	advance(0.0)

func advance(seconds: float) -> void:
	time = seconds
	if echo<-8: spark_time = time
	var roll := smoothstep(1.19,1.71,time)
	for i in dice.size():
		var model = dice[i]
		if not model.visible: continue
		var side := 2*i-1
		var center := Vector2(640+side*lerpf(60,230,roll),lerpf(377,484,roll)-sin(roll*PI)*84)
		model.position = center-model.pivot_offset
		model.modulate.a = smoothstep(1.19,1.32,time)
		model.scale = Vector2.ONE*(0.245+0.21*sin(roll*PI))
		model.pose(Basis(Vector3(0.5,side,0.2).normalized(),TAU*(1-roll))*model.orientations[19])
	finished = time >= DURATION
	queue_redraw()

func _draw() -> void:
	if finished: return
	if echo>-0.6: resound(1.0-smoothstep(1.15,1.39,time))
	var bars := smoothstep(0,0.13,time)*(1-smoothstep(1.10,1.45,time))
	for side: int in [-1,1]:
		var y := 360+side*(360-44*bars)
		draw_rect(Rect2(-1280,y,3840,side*(800+44*bars)),Color(0.012,0.008,0.008,bars))
		draw_line(Vector2(0,y),Vector2(1280,y),Color(GOLD,0.56*bars),1.2)
	# Sparks move out from the collision independently of the two fire fronts.
	for i in 155:
		var age := spark_time-0.64-0.16*fmod(i*0.618,1)
		if age<0 or age>0.72: continue
		var dir := Vector2.from_angle(i*2.4)*Vector2(1.64,1)
		var velocity := dir*(145+(i*107)%710)
		var point := Vector2(640,338)+velocity*age+Vector2(0,250*age*age)
		var spark := Color("ffd889") if i%3 else Color("ff7225")
		spark.a = 1-smoothstep(0.15,0.70,age)
		draw_line(point,point-velocity*0.017,spark,1+i%3*0.6,true)
		draw_circle(point,4,Color(spark,spark.a*0.18))
	var enter := smoothstep(0.66,0.86,time)
	var fade := 1.0-smoothstep(1.15,1.39,time)
	if enter<=0 or fade<=0: return
	var alpha := enter*fade
	var zoom := 1.0+0.7*(1-enter)
	var knock := maxf(0.0,echo+0.21)
	var shiver := Vector2(-sin(knock*46)*7*exp(-7*knock),0) if echo>-0.21 else Vector2.ZERO
	draw_set_transform(Vector2(640,338)+shiver,-0.15*(1-enter),Vector2.ONE*zoom)
	for i in 6:
		draw_circle(Vector2.ZERO,74+i*6,Color(INK,0.23*alpha))
	for side: int in [-1,1]:
		var angle := side*PI/2
		draw_arc(Vector2.ZERO,83,angle-1.29*enter,angle+1.29*enter,64,Color(GOLD,alpha),2,true)
		draw_arc(Vector2.ZERO,77,angle-1.07*enter,angle+1.07*enter,64,Color(GOLD,alpha*0.6),1,true)
		draw_line(Vector2(-9,side*83),Vector2(9,side*83),Color(GOLD,alpha),4)
		draw_line(Vector2(0,side*75),Vector2(0,side*91),Color(GOLD,alpha),3)
	lettering("VS",Vector2(0,30),94,alpha)
	draw_set_transform(Vector2.ZERO)
	for i in 2:
		var side := 2*i-1
		var center := Vector2(640+side*(365+126*(1-enter)),481)
		for j in 18:
			draw_rect(Rect2(center-Vector2(242+j*3,40+j*2),Vector2(484+j*6,80+j*4)),Color(INK,0.09*alpha))
		var pt := 54
		while pt>22 and FONT.get_string_size(names[i],HORIZONTAL_ALIGNMENT_LEFT,-1,pt).x>472: pt -= 1
		if i==0 and echo>0: faltering(names[i],center+Vector2(0,pt*0.30),pt,alpha)
		else: lettering(names[i],center+Vector2(0,pt*0.30),pt,alpha)
		for sign_x in [-1,1]:
			var p := center+Vector2(0,46)
			draw_line(p,p+Vector2(202*sign_x*enter,0),Color(GOLD,alpha),1.6,true)
			draw_circle(p+Vector2(208*sign_x*enter,0),3,Color(GOLD,alpha))

func lettering(title: String, pos: Vector2, pt: int, alpha: float) -> void:
	var start := pos-Vector2(FONT.get_string_size(title,HORIZONTAL_ALIGNMENT_LEFT,-1,pt).x/2,0)
	draw_string_outline(FONT,start+Vector2(0,3),title,HORIZONTAL_ALIGNMENT_LEFT,-1,pt,7,Color(INK,alpha))
	draw_string(FONT,start+Vector2(0,2),title,HORIZONTAL_ALIGNMENT_LEFT,-1,pt,Color(GOLD,alpha))
	draw_string(FONT,start,title,HORIZONTAL_ALIGNMENT_LEFT,-1,pt,Color(PAPER,alpha))

# What is left of the last toll crosses from the Ringer to the hunter.
func resound(fade: float) -> void:
	var from := Vector2(1010,300)
	for i in 3:
		var radius := 1100*(echo+0.55)-i*74
		if radius<60: continue
		var alpha: float = fade*(1-smoothstep(300,1250,radius))*[0.42,0.25,0.14][i]
		for j in 11:
			var off := (j-5)/5.0
			draw_arc(from,radius+off*26,PI*0.60,PI*1.40,96,Color(PAPER,alpha*0.42*exp(-3.2*off*off)),7.0,true)

# The bells take names. This one goes letter by letter, then comes back.
func faltering(title: String, pos: Vector2, pt: int, alpha: float) -> void:
	var left := pos.x-FONT.get_string_size(title,HORIZONTAL_ALIGNMENT_LEFT,-1,pt).x/2
	var last := maxi(1,title.length()-1)
	for i in title.length():
		var along := 1.0-float(i)/last
		var gone := smoothstep(0,0.40,echo-0.36*along)
		var back := smoothstep(0,0.45,echo-0.95-0.40*(1-along))
		var lost := gone*(1-back)
		var x := left+FONT.get_string_size(title.left(i),HORIZONTAL_ALIGNMENT_LEFT,-1,pt).x
		var wide := FONT.get_string_size(title[i],HORIZONTAL_ALIGNMENT_LEFT,-1,pt).x
		var at := Vector2(x-(12*gone*(1-back)),pos.y)
		var shown := alpha*lerpf(1.0,0.06,lost)
		draw_string_outline(FONT,at+Vector2(0,3),title[i],HORIZONTAL_ALIGNMENT_LEFT,-1,pt,7,Color(INK,shown))
		draw_string(FONT,at+Vector2(0,2),title[i],HORIZONTAL_ALIGNMENT_LEFT,-1,pt,Color(GOLD,shown))
		draw_string(FONT,at,title[i],HORIZONTAL_ALIGNMENT_LEFT,-1,pt,Color(PAPER,shown))
		var age := echo-0.36*along
		if age<=0 or age>1.1: continue
		for j in 9:
			var grain := fmod((i*9+j)*0.618,1.0)
			var rise := fmod((i*9+j)*0.417,1.0)
			var speck := Vector2(x+wide*grain,pos.y-pt*0.62*rise)
			speck += Vector2(-(60+90*rise)*age,-(8+26*grain)*age+18*age*age)
			draw_circle(speck,0.8+1.1*grain,Color(PAPER,alpha*0.7*smoothstep(0,0.12,age)*(1-smoothstep(0.35,1.1,age))),true,-1,true)
