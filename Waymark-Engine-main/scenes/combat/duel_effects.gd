extends ColorRect

# All timings are local to the panel. No changes to the simulation clock or RNG.
const Banner := preload("res://scenes/combat/warning.gd")
const Engraving := preload("res://scenes/combat/engraving.gd")
# Rythme des coups : elan, arret sur le choc, retour.
const SWING := .36
const FREEZE := .11
const RETURN := 1.35
# Rythme de la fin : dessin, contemplation, regard vers l'adversaire, retour au carnet.
const DRAW := Vector2(.45,2.25)
const LOOK := Vector2(3.30,4.20)
const BACK := Vector2(4.60,5.70)
const WRITE := .50
var arena
var panel
var banner := Banner.new()
var clock := 0.0
var warnings := 0
var warning_duration := 0.
var shield := 0.
var raised := false
var hold := 0.
var sparks := -1.
var pulse := 0.
var stroke: Tween
var warning := false
var finishing := false
var dying := false
var book
var spread
var print_layer := ColorRect.new()
var headless := DisplayServer.get_name()=="headless"
var active_stroke := false
var faded := {}

func setup(combat) -> void:
	arena = combat
	panel = arena.panel
	panel._arena.add_child(self)
	panel._arena.move_child(self,1)
	mouse_filter = MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	material = ShaderMaterial.new()
	material.shader = preload("res://scenes/combat/impact.gdshader")
	param("shield",preload("res://assets/karn/parade.png"))
	panel._arena.add_child(print_layer)
	panel._arena.move_child(print_layer,2)
	print_layer.mouse_filter = MOUSE_FILTER_IGNORE
	print_layer.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	print_layer.hide()
	arena.add_child(banner)
	banner.mouse_filter = MOUSE_FILTER_IGNORE
	banner.lesson = arena.duel.config.has("first_tip")
	hide()

func reduced() -> bool:
	return arena.session != null and arena.session.folio_menu and arena.session.menu.reduced

func param(key: String, value) -> void:
	material.set_shader_parameter(key,value)

func art(key: String, value) -> void:
	panel._art.material.set_shader_parameter(key,value)

func reset() -> void:
	if stroke: stroke.kill()
	active_stroke = false
	warning = false
	finishing = false
	warnings = 0
	raised = false
	sparks = -1.
	shield = 0.
	hold = 0.
	banner.t = -1.
	banner.queue_redraw()
	param("zoom",1.)
	for key in ["menace","lent","negatif","acier"]: param(key,0.)
	for key in ["trait","onde","gerbe","mud"]: param(key,-1.)
	art("ghost",0.)
	art("motion",Vector3.ZERO)
	art("tremor",Vector2.ZERO)
	art("poised",0.)
	art("defeated",0.)
	print_layer.hide()
	hide()

func dispose() -> void:
	if finishing: restore_page()
	reset()
	print_layer.queue_free()
	queue_free()

func announce() -> void:
	if not arena.duel.heavy or headless or not arena.duel.config.has("gesture"):
		arena.menu()
		return
	panel.intro.hide()
	arena.clear()
	arena.info.text = ""
	arena.headline.text = ""
	arena.note.text = ""
	warning = true
	banner.geste = arena.warning_gesture()
	clock = 0.
	warning_duration = 1.5 if warnings == 0 else .9
	warnings += 1
	param("foyer",Vector2(.8,.35))
	show()

func skip() -> bool:
	if warning:
		warning = false
		banner.t = -1.
		banner.queue_redraw()
		param("menace",0.)
		param("zoom",1.)
		hide()
		arena.menu()
		return true
	if finishing:
		restore_page()
		panel.hide()
		return true
	return false

func _process(delta: float) -> void:
	if headless or not panel.visible or panel._page.visible or panel.presenting: return
	if finishing:
		clock += delta
		ending()
		return
	if reduced(): art("poised",0.)
	if warning:
		clock += delta
		var t := minf(1.,clock/warning_duration)
		var weight := smoothstep(0.,.21,t)*(1.-smoothstep(.76,1.,t))
		param("menace",weight)
		param("zoom",1. if reduced() else 1.+weight*.14)
		param("elapsed",clock)
		banner.reduced = reduced()
		banner.t = t*1.28
		banner.queue_redraw()
		if t>=1.: skip()
	_pulse_defenses(delta)
	hold = maxf(0.,hold-delta)
	shield = move_toward(shield,float(raised or hold>0.),delta*5.)
	param("acier",shield)
	if sparks >= 0.:
		sparks += delta
		if sparks > .65: sparks = -1.
		param("gerbe",sparks)
	visible = warning or active_stroke or shield>0. or sparks>=0.
	if visible: param("area",panel._stage.size*panel._stage.scale/size)

func _pulse_defenses(delta: float) -> void:
	if arena.duel.config.get("defense_pulse",false) and arena.duel.turn == 1 and arena.duel.heavy and not warning and arena.buttons.get_child_count()>=4 and arena.duel.hero.pv>0:
		pulse += delta
		var bright := 1.2+.22*sin(6.*pulse)
		for index in [2,3]:
			var button = arena.buttons.get_child(index)
			if button.text.begins_with("Défense") or button.text.begins_with("Esquive"):
				button.modulate = Color(bright,bright*.9,.78)

func block(hit: bool) -> void:
	panel._player.update_hp(arena.duel.hero.pv)
	if hit:
		sparks = 0.
		hold = .30
	raised = false

func mark(direction: float, intensity: float, guarded: bool) -> String:
	var kind: String = "gold" if direction>0 else arena.duel.config.get("strike","blade")
	var end := Vector2(.37,.37) if guarded else Vector2(.06,.68)
	param("claws",kind=="claws")
	param("trait_largeur",(.32+.20*intensity) if kind=="claws" else (.6+.62*intensity))
	param("trait_teinte",Color("ffb64f") if direction>0 else Color("acd9ff"))
	param("trait_a",Vector2(.22,.04) if direction>0 else Vector2(.96,.1))
	param("trait_b",Vector2(.99,.74) if direction>0 else end)
	param("trait_creux",-.115 if direction>0 else .084)
	if kind=="bell":
		param("onde_mur",.37 if guarded else -1.)
		return "onde"
	if kind=="charge": return "mud"
	return "trait"

func strike(direction: float, hit: bool, strong: bool, contact: Callable, damage: int, critical: bool, dodge: bool) -> void:
	if stroke: stroke.kill()
	clear_stroke()
	var target = panel._enemy if direction>0 else panel._player
	var intensity := clampf(2.5*damage/maxi(1,target._max_hp),.18,1.)
	if strong: intensity = maxf(.65,intensity)
	if critical: intensity = 1.
	if hit: target.prepare_impact(intensity,critical)
	if headless:
		contact.call()
		return
	active_stroke = true
	show()
	var kind := mark(direction,intensity,raised)
	var duration := .91 if dodge else .66
	stroke = create_tween()
	stroke.tween_method(strike_frame.bind(direction,intensity,kind,dodge,hit),0.,.30,SWING)
	if not dodge: stroke.tween_callback(contact)
	stroke.tween_interval((FREEZE*1.6 if critical else FREEZE) if hit else 0.)
	stroke.tween_method(strike_frame.bind(direction,intensity,kind,dodge,hit),.30,duration,(duration-.30)*RETURN)
	stroke.tween_callback(clear_stroke)
	if dodge: stroke.tween_callback(contact)

func clear_stroke() -> void:
	active_stroke = false
	for key in ["trait","mud","onde"]: param(key,-1.)
	param("lent",0.)
	art("motion",Vector3.ZERO)
	art("tremor",Vector2.ZERO)
	art("ghost",0.)

func strike_frame(t: float, direction: float, power: float, kind: String, dodge: bool, hit: bool) -> void:
	var start := smoothstep(0.,.17,t)
	var reach := smoothstep(.17,.30,t)
	var back := 1.-smoothstep(.30,.66,t)
	var k := (.055+.05*power)*(-.36*start+1.36*reach)*back
	var path := (t-.165)/.135 if t<.30 else 1.+(t-.30)/.36
	if dodge:
		k *= .65
		path = .63*smoothstep(.15,.32,t)+.27*smoothstep(.32,.74,t)+1.1*smoothstep(.74,.91,t)
		param("lent",smoothstep(.14,.32,t)*(1.-smoothstep(.72,.91,t)))
	var actor := Vector3(k,0.,reach*back) if direction>0 else Vector3(0.,-k,-reach*back)
	if dodge and not reduced():
		actor.x = -.20*smoothstep(.18,.70,t)*(1.-smoothstep(.7,.91,t))
		art("ghost",minf(1.,-actor.x*6.))
	if kind=="mud":
		actor.y *= 1.45
		actor.z = reach*back*1.6
	if reduced():
		art("motion",Vector3.ZERO)
		art("ghost",0.)
		art("tremor",Vector2.ZERO)
	else:
		art("motion",actor)
		if hit and t>.30:
			panel._shake(clampf((t-.30)/.18,0.,1.),power)
	if kind=="onde":
		if not reduced(): param(kind,path*.58)
	elif kind=="mud": param(kind,path*.31)
	else: param(kind,path)

func finish(outcome: String, resume: Callable) -> void:
	if headless or not arena.session or not arena.duel.config.has("gesture"):
		panel.open_journal(outcome,arena.lost_hp,arena.duel.hero.pv_max,resume)
		return
	panel.intro.hide()
	reset()
	clock = 0.
	finishing = true
	dying = outcome=="mort"
	arena.buttons.hide()
	book = arena.session.story._book
	spread = book._layout._spread
	panel.journal_requested.emit(outcome,clampf(float(arena.lost_hp)/arena.duel.hero.pv_max,0.,1.),resume)
	panel._stage.mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_DISABLED
	panel._stage.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	art("poised",0.)
	art("standing",1)
	art("defeated",0.)
	for node in spread.get_children():
		if node is RichTextLabel or node is Label or node==spread._arrow or node==spread._stains:
			faded[node] = node.modulate.a
			node.modulate.a = 0.
	spread._plate.modulate.a = 0.
	print_layer.material = Engraving.make(panel._art.texture,panel._art.material.get_shader_parameter("enemy_portrait"),panel._art.material.get_shader_parameter("player_portrait"))
	ending()

func restore_page() -> void:
	finishing = false
	arena.buttons.show()
	panel._stage.show()
	panel._art.show()
	panel._arena.modulate.a = 1.
	panel._stage.modulate.a = 1.
	panel._stage.mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_INHERITED
	panel._stage.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
	panel.get_node("Arena/Atmosphere").modulate.a = 1.
	book.position = Vector2.ZERO
	book.scale = Vector2.ONE
	spread._plate.modulate.a = 1.
	for node in faded: node.modulate.a = faded[node]
	faded.clear()
	param("negatif",0.)
	print_layer.hide()
	hide()

func ending() -> void:
	if reduced():
		hide()
		param("negatif",0.)
		print_layer.hide()
		book.position = Vector2.ZERO
		book.scale = Vector2.ONE
		spread._plate.modulate.a = 1.
		for node in faded: node.modulate.a = faded[node]
		panel._stage.hide()
		panel._arena.modulate.a = 1.-smoothstep(0.,.42,clock)
		if clock>=.42: skip()
		return
	visible = clock < .20
	param("negatif",float(visible))
	var ui := 1.-smoothstep(.25,.75,clock)
	panel._stage.visible = ui>0.
	panel._stage.modulate.a = ui
	panel.get_node("Arena/Atmosphere").modulate.a = ui
	print_layer.visible = clock >= DRAW.x
	if not print_layer.visible: return
	var ink := clampf((clock-DRAW.x)/(DRAW.y-DRAW.x),0.,1.)
	panel._art.visible = ink<1.
	# Hold the completed drawing until LOOK.x, then track the right-hand portrait.
	var pan := smoothstep(LOOK.x,LOOK.y,clock)
	var pull := smoothstep(BACK.x,BACK.y,clock)
	var edge := smoothstep(BACK.x,BACK.x+.45,clock)
	var vanish := BACK.y+.60
	var fade := smoothstep(vanish,vanish+1.20,clock) if dying else 0.
	var text_start := vanish+1.20 if dying else BACK.y
	for node in faded: node.modulate.a = faded[node]*smoothstep(text_start,text_start+WRITE,clock)
	var mat: ShaderMaterial = print_layer.material
	mat.set_shader_parameter("edge",edge)
	mat.set_shader_parameter("ink",ink)
	mat.set_shader_parameter("strength",1.-fade)
	# Recompute the page transform even on a resize. The same 680 x 668
	# crop is sampled in the permanent plate and in the full-screen engraving.
	var stage: Vector2 = panel._stage.size
	var screen := size
	var crop := Rect2(600,0,680,668)
	var plate = spread._plate
	var bounds: Rect2 = book.get_global_transform().affine_inverse()*plate.get_global_rect()
	var unit := bounds.size/crop.size
	var camera_scale := maxf(screen.x/crop.size.x,screen.y/crop.size.y)
	var fit := minf(screen.x/stage.x,screen.y/stage.y)
	var magnification := lerpf(fit,camera_scale,pan)
	var aim := (stage*.5).lerp(crop.get_center(),pan)
	var corner := screen*.5-aim*magnification
	var extent := stage*magnification
	if pull>0.:
		var near := camera_scale/unit.x
		var z := pow(near,1.-pull)
		var offset := screen*.5-bounds.get_center()*near
		book.scale = Vector2.ONE*z
		book.position = offset*((z-1.)/(near-1.))
		corner = book.position+(bounds.position-crop.position*unit)*z
		extent = stage*unit*z
	mat.set_shader_parameter("view_rect",Vector4(corner.x/screen.x,corner.y/screen.y,extent.x/screen.x,extent.y/screen.y))
	if clock>=text_start+WRITE: skip()
