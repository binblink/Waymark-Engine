extends SceneTree

var die
var hits := 0

func _initialize() -> void:
	run.call_deferred()

func mouse(point: Vector2, down: bool) -> void:
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.position = point
	event.pressed = down
	root.push_input(event,true)

func run() -> void:
	var stage := Control.new()
	root.add_child(stage)
	stage.scale = Vector2.ONE*minf(0.75,root.size.x/1280.0)
	die = load("res://scenes/combat/hunter_die.gd").new()
	var mixer := AudioStreamPlayer.new()
	stage.add_child(mixer)
	die.mixer = mixer
	stage.add_child(die)
	die.landed.connect(func(_value): hits += 1)
	assert(die.model.orientations.size()==20)
	for i in 20:
		var frame: Basis = die.model.orientations[i]
		var opposite: Basis = die.model.orientations[19-i]
		assert(frame.inverse().z.is_equal_approx(-opposite.inverse().z))
	var expected := 0
	for delta in [Vector2.ZERO,Vector2(12,0),Vector2(-320,70),Vector2(0,-510)]:
		die.prepare(false)
		await process_frame
		assert(not die.rolling and die.value==0)
		var point: Vector2 = die.get_global_transform_with_canvas()*Vector2(80,80)
		mouse(point,true)
		assert(die.holding and not die.rolling)
		var motion := InputEventMouseMotion.new()
		motion.position = point + delta*stage.scale
		motion.button_mask = MOUSE_BUTTON_MASK_LEFT
		root.push_input(motion,true)
		assert(die.holding and not die.rolling)
		mouse(motion.position,false)
		assert(die.rolling and not die.holding)
		if delta.length()>0: assert(die.velocity.dot(delta)>0)
		if delta.length()==12: assert(die.velocity.length()<1500)
		expected += 1
		if not await check_landing(expected):
			return
	die.prepare(false)
	await process_frame
	var button: Button = die.launch_button
	var center := button.get_global_transform_with_canvas()*(button.size/2)
	var hover := InputEventMouseMotion.new()
	hover.position = center
	root.push_input(hover,true)
	mouse(center,true)
	mouse(center,false)
	assert(die.rolling)
	if not await check_landing(expected+1):
		return
	die.prepare(true)
	assert(die.rolling and not die.launch_button.visible)
	if not await check_landing(expected+2):
		return
	stage.queue_free()
	await process_frame
	await create_timer(.25).timeout
	print("D20 GESTURES PASS")
	quit()

func check_landing(expected: int) -> bool:
	# The die moves in simulation time, independent of render frequency.
	var timeout := create_timer(3.0)
	while not die.value and timeout.time_left > 0:
		await process_frame
	assert(die.hit_count >= 2)
	assert(die.voices[0].stream != null)
	if hits != expected or die.value not in range(1,21):
		push_error("Lancer %d, signaux reçus %d, face %d" % [expected,hits,die.value])
	elif not die.model.gem.basis.is_equal_approx(die.model.orientations[die.value-1]):
		push_error("Orientation incorrecte du dé")
	elif not die.position.is_equal_approx(die.clamp_center(die.position+die.HALF)-die.HALF):
		push_error("Dé hors du plateau")
	else:
		return true
	quit(1)
	return false
