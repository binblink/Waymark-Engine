extends "res://scenes/book/hunter_book.gd"

signal closed
signal healed
const TABS := ["Personnage", "Équipement", "Inventaire", "Carnet"]
var data: Dictionary
var quests: Dictionary
var notes: Array[Dictionary] = []
var note_index := 0
var tabs: Array[Button] = []
var current := 0
var condition: Label
var purse: Label
var vitality: ColorRect

func _ready() -> void:
	setup_book()
	condition = label(255,594,480,45,27)
	var track := ColorRect.new()
	track.color = Color("49251644")
	place(track,325,644,340,9)
	vitality = ColorRect.new()
	vitality.color = RED
	place(vitality,325,644,340,9)
	purse = label(260,674,470,44,25)
	for i in TABS.size():
		var tab := button(1377,191+i*78,177,TABS[i],switch.bind(i),true)
		tab.size.y = 58
		tabs.append(tab)
	button(1377,625,177,"Retour  ·  Échap",close,true)
	var panel := Control.new()
	content.add_child(panel)
	var p := maxi(0,Build.PROFILES.find(data.profil))
	art.set_shader_parameter("landscape_region",Vector4((p%3)/3.0,floorf(p/3.0)*0.5,1.0/3,0.5))
	var nameplate := label(255,499,480,56,39,data.nom)
	nameplate.clip_text = true
	nameplate.size.x = 480
	while nameplate.get_theme_font("font").get_string_size(data.nom,HORIZONTAL_ALIGNMENT_LEFT,-1,nameplate.get_theme_font_size("font_size")).x > 476 and nameplate.get_theme_font_size("font_size") > 18:
		nameplate.add_theme_font_size_override("font_size",nameplate.get_theme_font_size("font_size")-1)
	label(255,553,480,40,27,data.profil).add_theme_color_override("font_color",RED)
	content = panel
	draw_section()

func close() -> void:
	pages.cancel()
	hide()
	closed.emit()
	queue_free()

func switch(index: int) -> void:
	if index != current:
		current = index
		pages.flip(draw_section)

func heading(y: int, caption: String) -> void:
	label(860,y,470,42,28,caption).add_theme_color_override("font_color",RED)

func draw_section() -> void:
	for child in content.get_children():
		content.remove_child(child)
		child.queue_free()
	for i in tabs.size():
		tabs[i].position.x = 1360 if i == current else 1383
		tabs[i].get_theme_stylebox("normal").bg_color = RED if i == current else Color("273930")
	var quarter := ceili(4.0 * data.pv / data.pv_max)
	var state := ["Hors de combat","Gravement blessé","Blessé","Légèrement blessé","En bonne santé"]
	condition.text = "%s   ·   %d / %d PV" % [state[clampi(quarter,0,4)],data.pv,data.pv_max]
	vitality.size.x = clampf(340.0 * data.pv / data.pv_max,0,340)
	purse.text = "%d couronnes    ·    Destin   %d / 3" % [data.couronnes,data.destin]
	label(860,117,470,60,41,TABS[current]).add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	heading(176,"✦")
	match current:
		0:
			for i in Build.KEYS.size():
				var score := int(data[Build.KEYS[i]])
				var y := 238+i*56
				label(884,y,160,40,27,Build.STATS[i]).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
				for j in 10:
					var mark := ColorRect.new()
					mark.color = RED if j < score else Color("51291335")
					place(mark,1065+j*18,y+15,13,12)
				label(1250,y,60,40,28,str(score))
			heading(545,"Talent  ·  "+data.talent)
			var talent := Build.TALENTS.find(data.talent)
			if talent >= 0:
				label(875,598,440,83,25,Build.EFFECTS[talent]).autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		1:
			var slots := ["arme","armure","accessoire"]
			for i in slots.size():
				heading(245+i*145,["Arme","Protection","Accessoire"][i])
				var item := str(data.get(slots[i],""))
				label(862,294+i*145,466,48,28,item if item else "Aucun équipement")
		2:
			heading(238,"Potions de soin   ·   %d / 3" % data.potions)
			label(870,287,450,42,24,"Une potion rend jusqu’à 15 PV.")
			var use := button(965,351,260,"Boire une potion",drink,true)
			use.disabled = not can_drink()
			heading(446,"Objets de quête")
			var items := PackedStringArray()
			for key in quests:
				if data.get(key,false):
					items.append(quests[key])
			var list := RichTextLabel.new()
			place(list,875,505,440,184)
			list.add_theme_font_size_override("normal_font_size",21 if items.size()>5 else 25)
			list.add_theme_color_override("default_color",INK)
			list.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			list.text = "\n".join(items) if items.size() else "Aucun objet de quête."
		3:
			draw_note()


func draw_note() -> void:
	if notes.is_empty():
		label(885,326,420,150,28,"Les pages de votre carnet sont encore vierges.").autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		return
	var note := notes[note_index]
	heading(217,note.title)
	var body := label(862,268,466,360,25)
	body.name = "Note"
	body.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	body.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.text = note.text
	if notes.size() > 1:
		button(871,653,143,"Précédente",turn_note.bind(-1)).disabled = note_index == 0
		label(1015,653,160,42,24,"%d / %d" % [note_index+1,notes.size()])
		button(1176,653,143,"Suivante",turn_note.bind(1)).disabled = note_index == notes.size()-1


func turn_note(step: int) -> void:
	note_index = clampi(note_index+step,0,notes.size()-1)
	pages.flip(draw_section)

func can_drink() -> bool:
	return data.potions > 0 and data.pv > 0 and data.pv < data.pv_max

func drink() -> void:
	if can_drink():
		data.potions -= 1
		data.pv = mini(data.pv_max,data.pv+15)
		draw_section()
		healed.emit()
