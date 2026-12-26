extends "res://scenes/book/hunter_book.gd"

signal confirmed(scores: Dictionary)

var data: Dictionary
var chapter: int
var additions := [0,0,0,0,0]
var remaining := 2
var rows := []
var balance: Label
var health: Label
var accept: Button

func _ready() -> void:
	setup_book()
	var profile := maxi(0,Build.PROFILES.find(data.profil))
	art.set_shader_parameter("landscape_region",Vector4((profile%3)/3.0,floorf(profile/3.0)*0.5,1.0/3,0.5))
	var nameplate := label(270,520,452,65,41,data.nom)
	var font := nameplate.get_theme_font("font")
	var pt := 41
	while font.get_string_size(data.nom,HORIZONTAL_ALIGNMENT_LEFT,-1,pt).x > 445 and pt > 16:
		pt -= 1
	nameplate.add_theme_font_size_override("font_size",pt)
	label(270,590,452,44,28,data.profil).add_theme_color_override("font_color",RED)
	label(270,636,452,44,24,data.talent)
	label(855,112,480,47,26,"FIN DU CHAPITRE " + ["I","II","III"][chapter-1]).add_theme_color_override("font_color",RED)
	balance = label(850,171,490,58,37)
	for i in Build.KEYS.size():
		var y := 260+i*61
		label(880,y,146,42,26,Build.STATS[i]).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		var marks := []
		for j in 10:
			var dot := ColorRect.new()
			place(dot,1024+j*13,y+16,10,11)
			marks.append(dot)
		rows.append([marks,button(1168,y,42,"−",adjust.bind(i,-1)),label(1210,y,57,42,28),button(1267,y,42,"+",adjust.bind(i,1))])
	health = label(861,573,465,46,26)
	button(876,657,150,"Réinitialiser",reset)
	accept = button(1044,657,265,"Valider et continuer",submit,true)
	refresh()

func adjust(i: int, delta: int) -> void:
	if additions[i]+delta < 0 or delta > remaining or data[Build.KEYS[i]]+additions[i]+delta > 10:
		return
	additions[i] += delta
	remaining -= delta
	refresh()

func reset() -> void:
	additions.fill(0)
	remaining = 2
	refresh()

func refresh() -> void:
	balance.text = "Répartition terminée" if remaining == 0 else ("1 point à répartir" if remaining == 1 else "2 points à répartir")
	for i in rows.size():
		var base := int(data[Build.KEYS[i]])
		var score := base + int(additions[i])
		var row: Array = rows[i]
		for j in 10:
			row[0][j].color = (INK if j < base else RED) if j < score else Color("51291335")
		row[1].disabled = additions[i] == 0
		row[2].text = str(score)
		row[3].disabled = remaining == 0 or score >= 10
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
