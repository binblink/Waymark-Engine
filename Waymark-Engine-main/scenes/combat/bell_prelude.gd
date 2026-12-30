extends Control

## The Ringer's entrance. Four arms, four tolls: a fist, two hands, the veil,
## then the whole figure. The last toll sets off the ordinary fire.
const TOLLS := [1.35,2.85,4.20,6.20]
const CUTS := [0.0,2.24,3.68,4.72]
# The whole figure stands in the light of its own bell before the fire starts.
const STAND := 0.62
# The duel intro runs at half speed, and lingers on the two names.
const NAMES := 1.6
const LINGER := 2.35
const DURATION := 6.20+STAND+NAMES+LINGER+1.24

var veil := ColorRect.new()
var time := 0.0
var view := 0
var rubble: Array[Dictionary] = []
var glow := GradientTexture2D.new()
var frame := Transform2D.IDENTITY


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	veil.mouse_filter = Control.MOUSE_FILTER_IGNORE
	veil.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	veil.show_behind_parent = true
	veil.material = ShaderMaterial.new()
	veil.material.shader = preload("res://scenes/combat/bell_prelude.gdshader")
	add_child(veil)
	var ramp := Gradient.new()
	ramp.offsets = [0.0,0.35,0.7,1.0]
	ramp.colors = [Color.WHITE,Color(1,1,1,0.72),Color(1,1,1,0.20),Color(1,1,1,0)]
	glow.gradient = ramp
	glow.fill = GradientTexture2D.FILL_RADIAL
	glow.fill_from = Vector2(0.5,0.5)
	glow.fill_to = Vector2(1.0,0.5)
	hide()


func param(key: String, value) -> void:
	veil.material.set_shader_parameter(key,value)


func begin(place: Texture2D, figure: Texture2D, play_area: Vector2) -> void:
	param("nave",place)
	param("figure",figure)
	param("play_area",play_area)
	var chance := RandomNumberGenerator.new()
	chance.seed = 4
	rubble.clear()
	for i in 90:
		var near := pow(chance.randf(),3.4)
		var shape := PackedVector2Array()
		var corners := chance.randi_range(5,7)
		for j in corners:
			shape.append(Vector2.from_angle(TAU*(j+chance.randf_range(-0.3,0.3))/corners)*chance.randf_range(0.62,1.0)*Vector2(1.0,0.78))
		rubble.append({"shape":shape,"near":near,"x":chance.randf_range(-40,1320),"wait":chance.randf_range(0.02,1.25)*(1.0-0.4*near),
			"push":chance.randf_range(-26,26),"turn":chance.randf_range(-5,5),"angle":chance.randf()*TAU,"radius":lerpf(1.5,19.0,near)*chance.randf_range(0.8,1.25)})
	show()
	advance(0.0)


## Seconds of the ordinary intro for a moment of this one.
static func fire_time(seconds: float) -> float:
	var after: float = seconds-TOLLS[3]-STAND
	if after<NAMES: return after*0.5
	if after<NAMES+LINGER: return 0.8+0.32*(after-NAMES)/LINGER
	return 1.12+(after-NAMES-LINGER)*0.5


## Seconds since the sound reached the hunter's name.
func echo() -> float:
	return time-TOLLS[3]-STAND-NAMES-0.58


## The sparks of the collision keep the pace of the other duels.
func spark_time() -> float:
	return (time-TOLLS[3]-STAND)*0.5


# Raised slowly, held, dropped with the whole weight.
func pull(at: float, reach := 1.0) -> float:
	var t := time-at
	if t<-0.13:
		return lerpf(0.030,-0.030,smoothstep(-1.10,-0.30,t))*reach
	if t<0.0:
		return lerpf(-0.030,0.062,pow((t+0.13)/0.13,2.2))*reach
	return (0.040+0.022*exp(-5.0*t)*cos(17.0*t))*reach


func advance(seconds: float) -> void:
	time = seconds
	view = 0
	while view<3 and time>=CUTS[view+1]: view += 1
	var since: float = time-CUTS[view]
	var struck: float = time-TOLLS[view]
	var slow := since*0.018
	var source := Vector2.ZERO
	var arms := Vector4.ZERO
	var after := maxf(struck,0.0)
	match view:
		0:
			param("shot",Vector3(0.33,0.135,2.95+slow*4))
			param("placed",Vector2(0.10,0.02))
			param("place",Vector3(0.80,0.20,2.1+slow))
			param("blur",0.020)
			arms = Vector4(pull(TOLLS[0]),0.010*sin(time*1.3),0.006*sin(time*1.1+2),0)
			source = Vector2(-0.02,-0.12)
			param("ambient",0.110*smoothstep(0.10,0.85,time))
		1:
			param("shot",Vector3(0.80,0.365,2.75+slow*4))
			param("placed",Vector2(-0.10,0.0))
			param("place",Vector3(0.62,0.22,2.1+slow))
			param("blur",0.020)
			arms = Vector4(0,0,pull(TOLLS[1]),pull(TOLLS[1]+0.05))
			source = Vector2(-0.02,-0.10)
			param("ambient",0.110*smoothstep(0.0,0.35,since))
		2:
			param("shot",Vector3(0.17,0.47,2.35+slow*4))
			param("placed",Vector2(-0.10,0.02))
			param("place",Vector3(0.50,0.30,1.9+slow))
			param("blur",0.018)
			arms = Vector4(pull(TOLLS[2]),0,0,0)
			source = Vector2(0.40,-0.62)
			param("ambient",0.100*smoothstep(0.0,0.30,since))
		3:
			var rise := smoothstep(0.05,1.15,since)
			param("shot",Vector3(0.50,0.36,1.42+0.03*rise))
			param("placed",Vector2(0.03,0.165-0.080*rise+0.022*(1-exp(-9*after))*float(struck>=0.0)))
			param("place",Vector3(0.655,0.36,1.5+slow*0.8))
			param("blur",0.003)
			arms = Vector4(pull(TOLLS[3]),pull(TOLLS[3]+0.02),pull(TOLLS[3]+0.01),pull(TOLLS[3]+0.03))*1.15
			source = Vector2(0.10,-0.16)
			param("ambient",0.030*smoothstep(0.0,0.3,since)+0.140*smoothstep(0.25,1.2,since))
	var strength: float = [0.95,1.05,1.05,1.75][view]
	param("pulls",arms)
	param("lurch",0.035*(smoothstep(-0.13,0.0,struck)*exp(-2.4*after)) if view>1 else 0.0)
	param("breath",sin(smoothstep(0.10,0.42,struck)*PI*0.5)*(1-smoothstep(0.55,0.95,struck)) if view==2 else 0.0)
	param("toll",Vector3(source.x,source.y,struck))
	param("power",strength)
	param("speed",[1.5,1.6,1.7,1.35][view])
	param("warmth",[0.0,0.10,0.22,0.85][view]*(1.0 if view<3 else smoothstep(-0.02,0.10,struck)))
	param("dust",[0.55,0.75,0.9,1.5][view])
	# Before the last toll the air itself seems to wait.
	var still := 0.0
	if view==3:
		still = clampf(time-5.60,0.0,0.60)*0.94
	param("drift",time-still)
	param("clock",time)
	param("burn",fire_time(time) if fire_time(time)>=0.0 else -1.0)
	param("tremor",jolt(struck)*strength)
	veil.visible = fire_time(time)<1.0
	queue_redraw()


static func jolt(since: float) -> Vector2:
	if since<0.0 or since>0.8: return Vector2.ZERO
	return Vector2(sin(since*61.0)*0.5,cos(since*47.0))*0.0065*exp(-7.0*since)


func _draw() -> void:
	var unit := minf(size.x/1280,size.y/720)
	frame = Transform2D(0,Vector2.ONE*unit,0,(size-Vector2(1280,720)*unit)*0.5)
	draw_set_transform_matrix(frame)
	var after: float = time-TOLLS[3]
	if after>0:
		fall(after)
		ashes(after-STAND-0.55)
	# The bars of the ordinary intro take over once they are closed.
	if fire_time(time)<0.14:
		for side: int in [-1,1]:
			draw_rect(Rect2(-1280,360+side*(360-44),3840,side*844),Color(0.012,0.008,0.008))


# A soft smear along a direction: the blur of anything that moves fast.
func smear(at: Vector2, along: Vector2, half: Vector2, tint: Color) -> void:
	draw_set_transform_matrix(frame*Transform2D(along.angle(),at))
	draw_texture_rect(glow,Rect2(-half,half*2),false,tint)
	draw_set_transform_matrix(frame)


func fall(after: float) -> void:
	var fire := smoothstep(0.7,1.4,after)*(1.0-smoothstep(2.2,3.0,after))
	for stone in rubble:
		var t: float = after-stone.wait
		if t<=0: continue
		var pace: float = lerpf(0.72,1.5,stone.near)
		var at := Vector2(stone.x+stone.push*t,-40+(70*t+430*t*t)*pace)
		if at.y>800: continue
		var velocity := Vector2(stone.push,(70+860*t)*pace)
		var radius: float = stone.radius
		var alpha := 1.0-smoothstep(620,740,at.y)
		if stone.near>0.30:
			# Close to the eye, out of focus, against the light.
			smear(at,velocity,Vector2(radius*2.0+velocity.length()*0.016,radius*1.9),Color(0.05,0.035,0.03,0.72*(1.0-smoothstep(0.55,0.95,after))))
			continue
		var light := Color("b3a390").lerp(Color("ffa858"),fire*0.75)
		smear(at-velocity*0.018,velocity,Vector2(radius+velocity.length()*0.028,radius*1.15),Color(light,0.55*alpha))
		var turn := Transform2D(stone.angle+stone.turn*t,Vector2.ZERO)
		var points := PackedVector2Array()
		for corner in stone.shape: points.append(at+turn*corner*radius)
		draw_colored_polygon(points,Color(light.darkened(0.45),alpha))


# The figure that burnt comes down as ash while the names are read.
func ashes(since: float) -> void:
	if since<=0: return
	var shown := smoothstep(0.0,0.9,since)*(1.0-smoothstep(2.8,3.9,since))
	for i in 64:
		var a := fmod(i*0.618034,1.0)
		var b := fmod(i*0.754878,1.0)
		var c := fmod(i*0.569840,1.0)
		var at := Vector2(330+620*a+sin(since*(0.7+b)+i)*24,60+470*b+(26+40*c)*since)
		var size_ := 1.2+3.0*c*c
		var heat := (1.0-smoothstep(0.2,1.9,since-0.8*a))*float(i%3==0)
		var tone := Color(0.60,0.56,0.53).lerp(Color(1.0,0.48,0.16),heat)
		var tilt := Vector2.from_angle(i*1.7+since*(b-0.5)*3.0)
		smear(at,tilt,Vector2(size_*1.9,size_*(0.6+0.5*absf(sin(since*1.6+i)))),Color(tone,shown*(0.30+0.45*c+0.25*heat)*(1.0-smoothstep(560,650,at.y))))
