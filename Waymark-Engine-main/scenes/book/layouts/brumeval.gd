extends Control

signal travel(index: int)

const RED := Color("812413")
const INK := Color("352619")
const TEAL := Color("15433d")
const GOLD := Color("b48039")
const HAND := preload("res://assets/fonts/Caveat.ttf")
# Coordinates on the original engraving. Split strokes wherever a building
# hides the street. Never interpolate between two separate strokes.
const MARKET := Vector2(645,545)
const SQUARE := [MARKET,Vector2(681,540),Vector2(711,523),Vector2(735,519),Vector2(746,524)]
const EAST := [Vector2(764,535),Vector2(806,520),Vector2(839,507),
	Vector2(881,491),Vector2(901,479),Vector2(918,454),Vector2(918,442)]
const RIVER := EAST + [Vector2(967,455),Vector2(1017,469),Vector2(1038,489),Vector2(1083,515),
	Vector2(1127,529),Vector2(1191,542),Vector2(1226,550)]
const GATE := [
	SQUARE,
	RIVER + [Vector2(1253,531),
		Vector2(1268,512),Vector2(1270,483),Vector2(1291,463),Vector2(1332,446),
		Vector2(1347,432),Vector2(1358,413)],
	[Vector2(1350,335),Vector2(1360,315),Vector2(1401,295),Vector2(1411,281),
		Vector2(1405,264),Vector2(1387,249)]
]
const ROUTES := {
	"i2_huile":[SQUARE],
	"i2_aubin":[[MARKET,Vector2(601,550),Vector2(589,536),Vector2(598,516),Vector2(600,485),Vector2(613,461)]],
	"i2_lavoir":[SQUARE,RIVER + [Vector2(1253,531),Vector2(1268,512),Vector2(1270,483),Vector2(1291,463),Vector2(1332,446),Vector2(1347,432),Vector2(1358,413),Vector2(1377,403)]],
	"i2_fin_visites":[[MARKET,Vector2(616,579),Vector2(643,612),Vector2(678,635),
		Vector2(748,662),Vector2(810,663),Vector2(851,673),Vector2(867,695)],
		[Vector2(864,799),Vector2(866,850)]],
	"i1_parvis":[[MARKET,Vector2(609,539),Vector2(596,524),Vector2(596,502),
		Vector2(613,464),Vector2(619,436),Vector2(607,414)],
		[Vector2(590,319),Vector2(562,277),Vector2(551,270)]],
	"i1_grille":GATE, "i1_relais":GATE,
	"inn":[[MARKET,Vector2(582,567),Vector2(523,568),Vector2(483,588),Vector2(451,588)],
		[Vector2(475,685),Vector2(538,704),Vector2(574,723),Vector2(576,743),
			Vector2(564,757)], [Vector2(470,757),Vector2(425,771),Vector2(386,766),Vector2(376,754)]],
	"post":[SQUARE,EAST + [Vector2(923,423),Vector2(959,379)]],
	"i1_forge":[[MARKET,Vector2(582,567),Vector2(524,567),Vector2(509,555)]],
	"i1_moulin":[SQUARE,RIVER + [Vector2(1241,557)], [Vector2(1270,557),Vector2(1305,546),Vector2(1341,543),Vector2(1377,548),Vector2(1422,560)]],
	"i1_peage":[[MARKET,Vector2(616,579),Vector2(643,612),Vector2(678,635),
		Vector2(748,662),Vector2(810,663),Vector2(851,673),Vector2(867,695)],
		[Vector2(864,799),Vector2(866,850),Vector2(891,892)]]
}
var actions := {}
var pins := {}
var notes := {}
var selected := ""
var pen := Control.new()
var strokes: Array[PackedVector2Array] = []
var length := 0.0
var progress := 0.0
var captions := {}
var skin: BookTheme
var note: Label
var go: Button
var travel_hint: Label
var anim: Tween
var ink := ShaderMaterial.new()
var elapsed := 0.0

func _process(delta: float) -> void:
	if not is_visible_in_tree() or not ink.shader:
		return
	if PageFlipPanel.reduced_motion:
		if elapsed == 0.0:
			return
		elapsed = 0.0
	else:
		elapsed += delta
	ink.set_shader_parameter("clock",elapsed)

func present(theme_data: BookTheme, choices: Array, state: Dictionary) -> void:
	skin = theme_data
	size = Vector2(1600,900)
	var paper := TextureRect.new()
	paper.texture = skin.background
	paper.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	paper.size = size
	add_child(paper)
	var plate := TextureRect.new()
	plate.texture = preload("res://assets/karn/livre/brumeval.png")
	plate.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	plate.position = Vector2(220,76)
	plate.size = Vector2(1160,585)
	ink.shader = preload("res://scenes/book/layouts/atlas.gdshader")
	ink.set_shader_parameter("mill_running",not state.get("moulin_visite",0))
	ink.set_shader_parameter("flow_map",preload("res://assets/karn/livre/brumeval_flow.png"))
	plate.material = ink
	add_child(plate)
	for i in choices.size():
		actions[choices[i].next] = i
		captions[choices[i].next] = choices[i].text
	pen.mouse_filter = MOUSE_FILTER_IGNORE
	pen.draw.connect(_ornaments)
	add_child(pen)
	_label("Brumeval",Vector2(260,82),Vector2(260,62),skin.font_bold,48,INK)
	var fourth := actions.has("i2_hauteurs")
	var third := actions.has("i2_fin_visites")
	var day := "JOUR  II   ·   SOIR" if state.get("soir_annonce",0) else "JOUR  II"
	_label("JOUR  IV" if fourth else ("JOUR  III" if third else day),Vector2(273,139),Vector2(230,30),skin.font_bold,19,RED)
	note = _label("",Vector2(265,657),Vector2(496,104),HAND,30,RED)
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	go = _button("",Vector2(847,667),Vector2(475,55),26)
	go.pressed.connect(func(): travel.emit(actions[selected]))
	if fourth:
		_pin("i2_hauteurs","Vers les Veyr",Vector2(510,212),"Monter au parvis, puis longer l’église. Chercher dans la bibliothèque.")
		_pin("i2_huile","Étal jaune",Vector2(757,330),"Le marchand veut me vendre un reçu du conseil.","J’en ai fini avec le marchand.")
		_pin("i2_enclos","Vers le gué",Vector2(960,605),"Passer la porte sud. Les bergers offrent douze couronnes pour deux loups.","J’ai rendu les sonnailles." if state.get("sort_loups","") == "abandon" else "De retour du sentier des bergers.")
		_pin("post","Poste de garde",Vector2(945,175),"La couturière est revenue à la relève.")
		_pin("i2_aubin","Atelier d’Aubin",Vector2(544,301),"Le dernier clou qu’il a planté tient l’avis de prime.")
		for destination in ["i2_huile","i2_enclos","i2_hauteurs"]:
			if actions.has(destination):
				_select(destination)
				break
		return
	if third:
		_day_three(state)
		return
	_pin("i1_parvis","Église",Vector2(506,216),"Voir frère Aldren. Qui a convoqué le garçon ?" if state.get("date_convocation",0) else "Demander à Aldren les livres d’Éléonore.", "Le signet est bien de la main d’Éléonore.")
	_pin("i1_grille","Cimetière",Vector2(1162,117),"Pourquoi garder un cimetière ?", "Constance Veyr. Son cercueil ne contenait que des pierres." if state.get("lest_connu",0) else ("Constance Veyr. Tobin a porté son cercueil." if state.get("dates_tobin",0) else "Colin garde la grille."))
	if actions.has("i1_relais"):
		_pin("i1_relais","Colin",Vector2(1096,216),"Trois passes dans la cour. C’est lui qui tombe.")
	var inn := "i1_derniere" if actions.has("i1_derniere") else "inn"
	if not state.get("carte_consultee",false):
		travel_hint = _label("Choisissez un losange, puis confirmez ici.",Vector2(830,739),Vector2(510,34),skin.font_bold,21,INK)
		travel.connect(func(_index): state.carte_consultee = true, CONNECT_ONE_SHOT)
	_pin(inn,"Sanglier boiteux",Vector2(416,600),"Rentrer pour le souper. Ma chambre est déjà payée." if inn == "i1_derniere" else "Chez Berthe. Ma chambre est payée pour ce soir.")
	_pin("post","Poste de garde",Vector2(926,185),"La cour des recrues, en haut des marches.")
	var outcomes := {"libre":"La barrière est tombée. La route est libre.","couple":"Huit couronnes pour le couple. Les autres attendent.","patures":"Les familles ont pris le chemin des pâtures."}
	_pin("i1_peage","Route du sud",Vector2(978,609),"Le couple a déjà payé. Ça peut mal tourner.",outcomes.get(state.get("peage",""),"Le péage tient toujours."))
	if actions.has("i1_retour_forge"):
		_pin("i1_retour_forge","Forge",Vector2(475,370),"Repasser au comptoir avant le souper.")
	else:
		_pin("i1_forge","Forge",Vector2(475,370),"Au bout des étals rouges. Demander les prix.")
	_pin("i1_moulin","Moulin",Vector2(1268,490),"Traverser le pont pour voir la meunière.","Deux alliances. À qui appartient la plus grande ?")
	for key in ["i1_parvis","i1_grille",inn]:
		if actions.has(key) or key == "inn":
			_select(key)
			break

func _day_three(state: Dictionary) -> void:
	_pin("i2_plateau","Église",Vector2(506,216),"Avec qui Aldren prend-il ses repas ?", "J’ai recopié l’ordre de Mortemer." if state.get("ordre_detention",0) else "Je suis repassé à l’église.")
	_pin("i1_grille","Cimetière",Vector2(1162,117),"Tobin, le fossoyeur. Le lavoir est en contrebas.")
	_pin("post","Poste de garde",Vector2(926,185),"La cour des recrues, en haut des marches.")
	_pin("inn","Sanglier boiteux",Vector2(416,600),"Berthe n’arrive plus à décrire le visage de Perrine.")
	_pin("i1_forge","Forge",Vector2(475,370),"Au bout des étals rouges.")
	_pin("i2_aubin","Atelier d’Aubin",Vector2(585,302),"Aubin veut me montrer ce qu’on lui a apporté.","Trois bottes déchirées au talon. Repasser demain.")
	_pin("i2_moulin","Moulin",Vector2(1268,490),"Deux alliances. Quelqu’un a-t-il réclamé la seconde ?" if state.get("moulin_visite",0) else "Hugues était meunier. Demander de ses nouvelles.","J’ai vu les deux signatures dans le livre de comptes.")
	_pin("i2_lavoir","Lavoir",Vector2(1176,306),"À gauche avant le pont, sous le cimetière.","La lavandière est sortie de l’eau.")
	_pin("i2_fin_visites","Vers le gué",Vector2(955,605),"Rejoindre Ysilde avant la nuit. Vérifier ce qu’il me reste à faire.")
	for key in ["i2_plateau","i2_moulin","i2_lavoir","i2_aubin","i2_fin_visites"]:
		if actions.has(key):
			_select(key)
			break

func _label(caption: String, pos: Vector2, extent: Vector2, font: Font, pt: int, color: Color) -> Label:
	var item := Label.new()
	item.position = pos
	item.size = extent
	item.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	item.add_theme_font_override("font",font)
	item.add_theme_font_size_override("font_size",pt)
	item.add_theme_color_override("font_color",color)
	item.mouse_filter = MOUSE_FILTER_IGNORE
	item.text = caption
	add_child(item)
	return item

func _button(caption: String, pos: Vector2, extent: Vector2, pt: int) -> Button:
	var btn := Button.new()
	btn.text = caption
	btn.add_theme_font_override("font",skin.font_bold)
	btn.add_theme_font_size_override("font_size",pt)
	btn.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	btn.position = pos
	btn.size = extent
	add_child(btn)
	_color(btn,false)
	return btn

func _color(btn: Button, active: bool) -> void:
	for mode in ["normal","hover","focus","pressed"]:
		var box := StyleBoxFlat.new()
		var lit: bool = mode != "normal"
		box.bg_color = (RED if lit else TEAL) if active else Color("f6dfb4")
		box.border_color = GOLD if active else (RED if lit else Color("80512c"))
		box.set_border_width_all(2 if lit else 1)
		box.set_corner_radius_all(3)
		box.shadow_color = Color("30160055")
		box.shadow_size = 3
		box.shadow_offset = Vector2(0,2)
		btn.add_theme_stylebox_override(mode,box)
		var key: String = "font_color" if mode == "normal" else "font_"+mode+"_color"
		btn.add_theme_color_override(key,Color("fff0ca") if active else (RED if lit else INK))

func _pin(key: String, caption: String, center: Vector2, memo: String, seen := "") -> void:
	var ready := actions.has(key)
	notes[key] = memo if ready or seen.is_empty() else seen
	var title := ("◆  " if ready else ("✓  " if seen else "")) + caption
	var extent := Vector2(skin.font_bold.get_string_size(title,HORIZONTAL_ALIGNMENT_LEFT,-1,24).x+30,42)
	var btn := _button(title,center-extent*0.5,extent,24)
	if not ready:
		for mode in ["normal","hover","focus","pressed"]:
			btn.add_theme_stylebox_override(mode,StyleBoxEmpty.new())
		btn.add_theme_color_override("font_outline_color",Color("ffedc5"))
		btn.add_theme_constant_override("outline_size",6)
	btn.pressed.connect(_select.bind(key))
	btn.focus_entered.connect(_select.bind(key))
	pins[key] = btn

func _select(key: String) -> void:
	if selected == key:
		return
	selected = key
	if anim:
		anim.kill()
	_update()
	strokes.clear()
	length = 0.0
	var route = {"i1_retour_forge":"i1_forge","i2_enclos":"i2_fin_visites","i2_hauteurs":"i1_parvis","i1_derniere":"inn","i2_moulin":"i1_moulin","i2_plateau":"i1_parvis"}.get(key,key)
	for section in ROUTES[route]:
		var line := PackedVector2Array()
		for point in section:
			var pos := _on_map(point)
			if not line.is_empty():
				length += pos.distance_to(line[-1])
			line.append(pos)
		strokes.append(line)
	_trace(0)
	anim = create_tween().set_parallel()
	anim.tween_method(_trace,0.0,1.0,0.65)
	anim.tween_property(note,"visible_ratio",1.0,0.45).from(0.0)

func _update() -> void:
	for key in pins:
		if actions.has(key):
			_color(pins[key],key == selected)
		else:
			pins[key].add_theme_color_override("font_color",RED if key == selected else INK)
	go.position.y = 686
	note.text = notes[selected]
	go.visible = actions.has(selected)
	if travel_hint:
		travel_hint.text = "Choisissez un losange, puis confirmez ici." if go.visible else "Pour partir, choisissez un lieu marqué d’un losange."
	if go.visible:
		go.text = captions[selected]
		_color(go,true)

func _on_map(point: Vector2) -> Vector2:
	return Vector2(220,76) + point * Vector2(1160,585) / Vector2(1681,936)

func _trace(amount: float) -> void:
	progress = amount * length
	pen.queue_redraw()

func _draw_route() -> void:
	var remaining := progress
	for line in strokes:
		for i in range(1,line.size()):
			if remaining <= 0.001:
				return
			var a := line[i-1]
			var b := line[i]
			pen.draw_line(a,a.move_toward(b,remaining),RED,3.5,true)
			pen.draw_circle(a,1.75,RED,true,-1,true)
			remaining -= a.distance_to(b)

func _ornaments() -> void:
	_draw_route()
	pen.draw_circle(_on_map(MARKET),11,Color("ffe5ad"))
	pen.draw_circle(_on_map(MARKET),8,RED)
	pen.draw_circle(_on_map(MARKET),3,Color("ffe5ad"))
	var c := Vector2(304,265)
	for r in [31,36]:
		pen.draw_arc(c,r,0,TAU,64,INK,1.2,true)
	for i in 8:
		var v := Vector2.UP.rotated(i*PI/4)
		var arm := c+v*(54 if i%2 == 0 else 29)
		for side in [-1,1]:
			var foot: Vector2 = c+v.orthogonal()*side*8
			var tri := PackedVector2Array([c,arm,foot,c])
			pen.draw_colored_polygon(tri.slice(0,3),INK if side == 1 else GOLD)
			pen.draw_polyline(tri,INK,1,true)
	pen.draw_string(skin.font_bold,c+Vector2(-9,-57),"N",HORIZONTAL_ALIGNMENT_LEFT,-1,23,INK)
	for x in [309,875]:
		pen.draw_line(Vector2(x,650),Vector2(x+416,650),GOLD,1.4)
		pen.draw_rect(Rect2(x+205,647,6,6),RED)
