extends SceneTree

# Requires a rendering device (run with --windowed --script res://tests/atlas_motion_test.gd).
var errors := 0

func _initialize() -> void:
	run.call_deferred()

func frame(view: Viewport) -> Image:
	await RenderingServer.frame_post_draw
	return view.get_texture().get_image()

func run() -> void:
	var game = load("res://scenes/story/game_demo.tscn").instantiate()
	root.add_child(game)
	var story = game._narrative
	story.session.preview = true
	var layout = game._book._layout
	layout._page_flip.enabled = false
	var states: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	var state: Dictionary = states.i1_carte.duplicate(true)
	state.vars.moulin_visite = 0
	story.restore(state)
	await create_timer(.7).timeout
	var atlas = layout._atlas
	if not atlas.ink.get_shader_parameter("mill_running"):
		errors += 1
	var capture := "--capture" in OS.get_cmdline_user_args()
	root.mode = Window.MODE_WINDOWED
	for resolution in [Vector2i(1280,720),Vector2i(1920,1080)]:
		root.size = resolution
		await create_timer(.35).timeout
		var shot := await frame(root)
		print("Map in book ",shot.get_size())
		if capture:
			shot.save_png("res://.godot/book%d.png" % resolution.x)
	PageFlipPanel.reduced_motion = true
	await process_frame
	await process_frame
	if atlas.ink.get_shader_parameter("clock") != 0.0:
		errors += 1
	var view := SubViewport.new()
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	view.size = Vector2i(1681,936)
	root.add_child(view)
	var plate := TextureRect.new()
	plate.texture = preload("res://assets/karn/livre/brumeval.png")
	plate.material = atlas.ink.duplicate()
	plate.size = view.size
	view.add_child(plate)
	await process_frame
	var still := await frame(view)
	if still.get_data() != (await frame(view)).get_data():
		errors += 1
	plate.material.set_shader_parameter("clock",.2)
	var a := await frame(view)
	plate.material.set_shader_parameter("clock",1.17)
	var b := await frame(view)
	if capture:
		a.get_region(Rect2i(1490,490,110,120)).save_png("res://.godot/wheel_a.png")
		b.get_region(Rect2i(1490,490,110,120)).save_png("res://.godot/wheel_b.png")
	check_region(a,b,Rect2i(1535,530,27,15),true)
	check_region(a,b,Rect2i(1510,540,6,36),true)
	for region in [Rect2i(250,512,24,39),Rect2i(333,511,28,28),Rect2i(1360,617,35,13),
			Rect2i(1495,620,26,17),Rect2i(1385,778,30,11),Rect2i(1550,286,12,16)]:
		check_region(a,b,region,true)
	for region in [Rect2i(242,556,28,26),Rect2i(326,544,25,32),Rect2i(1280,548,86,24),
			Rect2i(1550,562,2,34),Rect2i(1572,564,16,24),Rect2i(1546,551,9,9),
			Rect2i(1522,502,45,8),Rect2i(432,150,675,572),Rect2i(1470,755,14,9)]:
		check_region(a,b,region,false)
	if capture:
		atlas.set_process(false)
		for i in 144:
			atlas.ink.set_shader_parameter("clock",.2+i/24.0)
			var shot := await frame(root)
			shot.save_jpg("res://.godot/atlas%03d.jpg"%i,.98)
	state.vars.moulin_visite = 1
	story.restore(state)
	await process_frame
	if layout._atlas.ink.get_shader_parameter("mill_running"):
		errors += 1
	plate.material = layout._atlas.ink.duplicate()
	plate.material.set_shader_parameter("clock",2.5)
	check_region(still,await frame(view),Rect2i(1504,510,81,90),false)
	print("Atlas errors ",errors)
	quit(errors)

func check_region(a: Image,b: Image,region: Rect2i,moving: bool) -> void:
	var changed := a.get_region(region).get_data() != b.get_region(region).get_data()
	if moving != changed:
		push_error("Unexpected motion state at ",region)
		errors += 1
