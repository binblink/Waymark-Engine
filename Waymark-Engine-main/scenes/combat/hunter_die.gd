extends Control

signal landed(face: int)
const HOME := Vector2(560,229)
const HALF := Vector2(80,80)
const GRAVITY := 2450.0
const REST := 91.0
var enemy := false
var rolling := false
var holding := false
var value := 0
var model := preload("res://scenes/dice/engraved_die.gd").new()
var launch_button := DuelButton.new()
var bounds := Rect2(95,200,1090,374)
var velocity := Vector2.ZERO
var height := 0.0
var rise := 0.0
var angular := Vector3.ZERO
var elapsed := 0.0
var settle := 0.0
var target := 0
var start_frame := Basis.IDENTITY
var grip := Vector2.ZERO
var samples: Array[Vector3] = []
var origin := Vector2.ZERO
var trail: Array[Vector2] = []
var pointer := Vector2.ZERO
var pulse := 0.0
const IMPACTS := [preload("res://assets/karn/sons/de_choc_1.wav"),preload("res://assets/karn/sons/de_choc_2.wav"),preload("res://assets/karn/sons/de_choc_3.wav")]
const FACETS := [preload("res://assets/karn/sons/de_roule_1.wav"),preload("res://assets/karn/sons/de_roule_2.wav"),preload("res://assets/karn/sons/de_roule_3.wav")]
var mixer: AudioStreamPlayer
var voices: Array[AudioStreamPlayer] = []
var texture_rng := RandomNumberGenerator.new()
var next_click := 0.0
var rotation_since_click := 0.0
var hit_count := 0

# Independent randomness keeps the sound from changing the next d20.
func _contact(strength: float, impact := false) -> void:
	if not is_instance_valid(mixer) or elapsed < next_click or not is_visible_in_tree(): return
	next_click = elapsed + 0.036
	var voice := voices[hit_count % voices.size()]
	var clips := IMPACTS if impact else FACETS
	voice.stream = clips[texture_rng.randi_range(0,clips.size()-1)]
	voice.bus = mixer.bus
	voice.volume_db = mixer.volume_db + linear_to_db(clampf(strength,0.06,0.86))
	voice.pitch_scale = texture_rng.randf_range(0.88,1.05)
	voice.play()
	hit_count += 1

func _ready() -> void:
	for i in 3:
		var voice := AudioStreamPlayer.new()
		add_child(voice)
		voices.append(voice)
	visibility_changed.connect(func():
		if not is_visible_in_tree():
			for voice in voices: voice.stop())
	size = HALF*2
	focus_mode = FOCUS_ALL
	add_child(model)
	launch_button.text = "Lancer le dé"
	launch_button.size = Vector2(228,54)
	launch_button.position = Vector2(-34,187)
	launch_button.pressed.connect(launch)
	add_child(launch_button)
	set_process(false)

func prepare(auto: bool) -> void:
	position = HOME
	enemy = auto
	value = 0
	holding = false
	rolling = false
	height = 0
	model.position = Vector2(-22,-22)
	model.scale = Vector2.ONE
	elapsed = 0
	next_click = 0
	rotation_since_click = 0
	hit_count = 0
	settle = 0
	velocity = Vector2.ZERO
	trail.clear()
	samples.clear()
	mouse_default_cursor_shape = CURSOR_POINTING_HAND
	launch_button.visible = not auto
	model.surface.set_shader_parameter("obsidian",enemy)
	model.surface.set_shader_parameter("waiting",not auto)
	model.pose(model.orientations[19])
	show()
	set_process(true)
	if auto: launch()
	else: grab_focus()

func _gui_input(event: InputEvent) -> void:
	if rolling or enemy: return
	if event.is_action_pressed("ui_accept") and not event.is_echo():
		accept_event()
		launch()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		accept_event()
		holding = true
		mouse_default_cursor_shape = CURSOR_DRAG
		launch_button.hide()
		origin = get_transform()*event.position
		grip = origin-position
		sample(origin)

# During capture the die moves under the cursor. Measure in the fixed arena,
# including releases beyond its hit box and when the viewport is scaled.
func _input(event: InputEvent) -> void:
	if not holding or not event is InputEventMouse: return
	var point: Vector2 = get_parent().get_global_transform_with_canvas().affine_inverse()*event.position
	if event is InputEventMouseMotion:
		sample(point)
		position = (point-grip).clamp(Vector2(0,0),Vector2(1120,560))
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		sample(point)
		launch()

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT and holding:
		holding = false
		prepare(false)

func clamp_center(center: Vector2) -> Vector2:
	var point := center.clamp(bounds.position+Vector2.ONE*REST,bounds.end-Vector2.ONE*REST)
	# Keep the landing clear of the two health bars.
	if bounds.end.y > 500 and absf(point.x-640)>140 and point.y>322:
		if absf(point.x-640)-140 < point.y-322:
			point.x = 640+signf(point.x-640)*140
		else:
			point.y = 322
	return point

# Use the last 110 ms in local coordinates so a flick is independent of window scale.
func sample(point: Vector2) -> void:
	pointer = point
	var now := Time.get_ticks_usec()/1000000.0
	samples.append(Vector3(point.x,point.y,now))
	while samples.size()>1 and now-samples[0].z>0.11:
		samples.pop_front()
	var dt := maxf(now-samples[0].z,0.012)
	velocity = ((point-Vector2(samples[0].x,samples[0].y))/dt).limit_length(2400)
	if velocity.length()>20:
		var axis := Vector3(velocity.y,velocity.x,0).normalized()
		model.pose(Basis(axis,0.24)*model.orientations[19])

func launch() -> void:
	if rolling or not visible: return
	var flick := holding and pointer.distance_to(origin)>5
	holding = false
	rolling = true
	launch_button.hide()
	mouse_default_cursor_shape = CURSOR_ARROW
	target = randi_range(1,20)
	model.surface.set_shader_parameter("waiting",false)
	if not flick:
		velocity = Vector2(-700 if enemy else 700,randf_range(-220,220))
	elif velocity.length()<90:
		velocity = (pointer-origin).normalized()*90
	velocity = velocity.limit_length(2050)
	height = 32
	rise = 145 + velocity.length()*0.16
	angular = Vector3(velocity.y,velocity.x,velocity.length()*0.35).normalized()*(11+velocity.length()*0.015)
	queue_redraw()

func _process(delta: float) -> void:
	if not is_visible_in_tree():
		set_process(false)
		return
	pulse += delta
	if not rolling:
		height = 28.0 if holding else 5.0+sin(pulse*3.0)*2.8
		if not holding:
			model.pose(Basis(Vector3.UP,sin(pulse*1.7)*0.12)*model.orientations[19])
	elif value == 0:
		var remaining := minf(delta,0.1)
		while remaining>0.0 and value==0:
			var dt := minf(remaining,1.0/120.0)
			step(dt)
			remaining -= dt
		if velocity.length()>160:
			trail.append(position+HALF)
			if trail.size()>10: trail.pop_front()
		elif not trail.is_empty(): trail.pop_front()
	model.position = Vector2(-22,-22)-Vector2(0,height*0.40)
	model.scale = Vector2.ONE*(1.0+height*0.002)
	queue_redraw()

func step(dt: float) -> void:
	elapsed += dt
	if settle>0:
		settle = minf(1,settle+dt/0.24)
		model.pose(start_frame.slerp(model.orientations[target-1],smoothstep(0,1,settle)))
		if settle>=1:
			value = target
			trail.clear()
			set_process(false)
			landed.emit(value)
		return
	var previous := position+HALF
	var next := previous+velocity*dt
	var center := clamp_center(next)
	var edge := clamp_center(previous)
	for i in 2:
		# A release beyond the tray's edge should bounce back into play,
		# without snapping the die away from the pointer.
		var gap := edge[i]-previous[i]
		if absf(gap)>0.01 and gap*(center[i]-next[i])>0:
			velocity[i] = signf(gap)*maxf(520.0,absf(velocity[i])*0.96)
			center[i] = move_toward(previous[i],edge[i],absf(velocity[i])*dt)
			continue
		if center[i] != next[i]:
			if height < 25: _contact(absf(velocity[i])/2300.,true)
			velocity[i] *= -0.62
			angular[1-i] *= -0.8
			angular.z *= -0.9
	position = center-HALF
	rise -= GRAVITY*dt
	height += rise*dt
	if height <= 0:
		height = 0
		if rise < -75:
			_contact(-rise/570.,true)
			rise *= -0.44
			velocity *= 0.76
			angular *= 0.72
		else:
			rise = 0
			rotation_since_click += angular.length()*dt
			if rotation_since_click >= 0.58:
				rotation_since_click = 0
				_contact(minf(0.32,velocity.length()/1100.))
			velocity *= exp(-dt*9.0)
			angular *= exp(-dt*6.0)
	model.pose((Basis(angular.normalized(),angular.length()*dt)*model.gem.basis).orthonormalized())
	if height==0 and rise==0 and velocity.length()<70 and elapsed>0.39:
		_contact(0.12)
		start_frame = model.gem.basis
		settle = 0.001

func _draw() -> void:
	var tint := Color("fb542b") if enemy else Color("f6ce80")
	for i in trail.size():
		draw_circle(trail[i]-position,10+3*i,Color(tint,0.018*i))
	for i in 9:
		draw_circle(HALF+Vector2(4,12+height*0.35),54+i*5,Color(0,0,0,0.105-height*0.0007))
	if not rolling or value in [1,20]:
		var radius := 102.0 if holding else 98.0+sin(pulse*2)*2
		for i in 8:
			var angle := i*TAU/8+pulse*0.13
			draw_arc(HALF,radius,angle+0.07,angle+0.71,24,Color(tint,0.62),1.3,true)
			draw_circle(HALF+Vector2.from_angle(angle)*radius,2.3,tint)
	if holding and velocity.length()>85:
		var dir := velocity.normalized()
		var end := HALF+dir*(110+velocity.length()*0.042)
		draw_line(HALF+dir*85,end,tint,2,true)
		draw_polyline(PackedVector2Array([end-dir*13+dir.orthogonal()*6,end,end-dir*13-dir.orthogonal()*6]),tint,3,true)
