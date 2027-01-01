extends "res://scenes/book/hunter_book.gd"

signal confirmed(scores: Dictionary)

var data: Dictionary
var chapter: int
var hint := ""
var additions := [0,0,0,0,0]
var remaining := 2
var rows := []
var body: Label
var mind: Label
var health: Label
var accept: Button

func _ready() -> void:
	setup_book()
	var profile := maxi(0,Build.PROFILES.find(data.profil))
	profile_art(profile)
	var nameplate := label(270,516,452,58,41,data.nom)
	var font := nameplate.get_theme_font("font")
	var pt := 41
	while font.get_string_size(data.nom,HORIZONTAL_ALIGNMENT_LEFT,-1,pt).x > 445 and pt > 16:
		pt -= 1
	nameplate.add_theme_font_size_override("font_size",pt)
	label(260,576,472,40,25,data.profil+"  ·  "+data.talent).add_theme_color_override("font_color",RED)
	label(258,632,476,35,21,"L’Agilité améliore aussi votre discrétion.")
	label(258,674,476,35,21,"Elle rend les attaques ennemies moins précises.")
	label(855,92,480,47,26,"FIN DU CHAPITRE " + ["I","II","III"][chapter-1]).add_theme_color_override("font_color",RED)
	body = label(850,138,490,43,29)
	mind = label(850,326,490,43,29)
	for header in [body,mind]:
		header.add_theme_color_override("font_color",RED)
	for i in Build.KEYS.size():
		var y := 182+i*71+(49 if i>=2 else 0)
		var uses := ["PV, dégâts, intimidation et efforts physiques","Toucher, éviter les coups, esquiver et fuir","Déductions, connaissances et énigmes","Négociation, persuasion, mensonge et répartie","Indices, pièges, mensonges et embuscades"]
		label(880,y+37,435,28,20,uses[i]).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		label(880,y,146,42,26,Build.STATS[i]).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		var marks := []
		for j in 10:
			var dot := ColorRect.new()
			place(dot,1024+j*13,y+16,10,11)
			marks.append(dot)
		rows.append([marks,button(1168,y,42,"−",adjust.bind(i,-1)),label(1210,y,57,42,28),button(1267,y,42,"+",adjust.bind(i,1))])
	health = label(861,573,465,46,26)
	if not hint.is_empty():
		label(843,614,500,35,21,hint)
	button(876,657,150,"Réinitialiser",reset)
	accept = button(1044,657,265,"Valider et continuer",submit,true)
	refresh()

func body_full() -> bool:
	return data.force >= 10 and data.agilite >= 10

func available(i: int) -> bool:
	var physical: int = additions[0]+additions[1]
	if remaining <= 0 or additions[i] > 0 or data[Build.KEYS[i]] >= 10:
		return false
	# Old saves may already have capped both physical scores.
	if i < 2:
		return physical == 0
	return body_full() or not additions.slice(2).has(1)

func adjust(i: int, delta: int) -> void:
	if delta not in [-1,1] or (delta == 1 and not available(i)) or (delta == -1 and additions[i] == 0):
		return
	additions[i] += delta
	remaining -= delta
	refresh()

func reset() -> void:
	additions.fill(0)
	remaining = 2
	refresh()

func refresh() -> void:
	var physical: int = additions[0]+additions[1]
	body.text = "Le corps   ·   " + ("Maximum atteint" if body_full() else ("1 point" if physical == 0 else "Point attribué"))
	var mental: int = remaining - (0 if physical or body_full() else 1)
	mind.text = "L’esprit   ·   " + ["Point attribué","1 point","2 points"][mental]
	for i in rows.size():
		var base := int(data[Build.KEYS[i]])
		var score := base + int(additions[i])
		var row: Array = rows[i]
		for j in 10:
			row[0][j].color = (INK if j < base else RED) if j < score else Color("51291335")
		row[1].disabled = additions[i] == 0
		row[2].text = str(score)
		row[3].disabled = not available(i)
	health.text = "PV maximum   ·   %d" % (20+3*(data.force+additions[0]))
	accept.disabled = remaining != 0

func submit() -> void:
	if remaining != 0:
		return
	var scores := {}
	for i in Build.KEYS.size():
		scores[Build.KEYS[i]] = int(data[Build.KEYS[i]])+additions[i]
	scores.pv_max = 20 + 3*scores.force
	scores.palier = chapter
	confirmed.emit(scores)
