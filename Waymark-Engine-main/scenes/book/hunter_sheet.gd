extends "res://scenes/book/hunter_book.gd"

signal closed
signal healed
signal section_changed(index: int)
signal note_read

const TABS := ["Personnage", "Équipement", "Inventaire", "Carnet"]
const Journal = preload("res://scripts/modules/karn_journal.gd")
const Paper = preload("res://scenes/book/journal_paper.gd")
const BOLD = preload("res://assets/fonts/EBGaramond-Bold.ttf")
const SECTIONS := ["Les gens","Les pistes","Mes affaires"]
const ROWS := 9
const SPREAD := ROWS*2

var data: Dictionary
var quests: Dictionary
var notes: Array[Dictionary] = []
var group: Array[Dictionary] = []
var section := 0
var note_index := -1
var reading_size := 0
var note_part := 0
var parts: Array[String] = []
var list_page := 0
var read_notes := {}
var default_focus: Button
var profile := Control.new()
var tabs: Array[Button] = []
var current := 0
var condition: Label
var purse: Label
var vitality: ColorRect

func _ready() -> void:
	var backdrop := ColorRect.new()
	backdrop.color = Color("100a07")
	backdrop.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	add_child(backdrop)
	setup_book()
	var root := content
	root.add_child(profile)
	content = profile
	condition = label(255,594,480,45,27)
	var track := ColorRect.new()
	track.color = Color("49251644")
	place(track,325,644,340,9)
	vitality = ColorRect.new()
	vitality.color = RED
	place(vitality,325,644,340,9)
	purse = label(260,674,470,44,25)
	content = root
	for i in TABS.size():
		var tab := button(30,191+i*78,177,TABS[i],switch.bind(i),true,Trim.SPINE)
		tab.size.y = 58
		tabs.append(tab)
	button(30,625,177,"Retour  ·  Échap",close,true,Trim.SHORTCUT)
	var panel := Control.new()
	content.add_child(panel)
	var p := maxi(0,Build.PROFILES.find(data.profil))
	profile_art(p)
	content = profile
	var nameplate := label(255,499,480,56,39,data.nom)
	nameplate.clip_text = true
	nameplate.size.x = 480
	while nameplate.get_theme_font("font").get_string_size(data.nom,HORIZONTAL_ALIGNMENT_LEFT,-1,nameplate.get_theme_font_size("font_size")).x > 476 and nameplate.get_theme_font_size("font_size") > 18:
		nameplate.add_theme_font_size_override("font_size",nameplate.get_theme_font_size("font_size")-1)
	label(255,553,480,40,27,data.profil).add_theme_color_override("font_color",RED)
	content = panel
	draw_section()
	tabs[0].grab_focus()

func close() -> void:
	pages.cancel()
	hide()
	closed.emit()
	queue_free()

func switch(index: int) -> void:
	if index != current:
		current = index
		note_index = -1
		list_page = 0
		tabs[index].grab_focus()
		pages.flip(draw_section)

func heading(y: int, caption: String) -> void:
	label(860,y,470,42,28,caption).add_theme_color_override("font_color",RED)

func draw_section() -> void:
	for child in content.get_children():
		content.remove_child(child)
		child.queue_free()
	for i in tabs.size():
		tabs[i].position.x = 52 if i == current else 30
		Trim.select(tabs[i],i == current)
	var quarter := ceili(4.0 * data.pv / data.pv_max)
	var state := ["Hors de combat","Gravement blessé","Blessé","Légèrement blessé","En bonne santé"]
	condition.text = "%s   ·   %d / %d PV" % [state[clampi(quarter,0,4)],data.pv,data.pv_max]
	vitality.size.x = clampf(340.0 * data.pv / data.pv_max,0,340)
	purse.text = "%s    ·    Destin   %d / 3" % [EffectRunner.purse(data.couronnes),data.destin]
	profile.show()
	portrait.show()
	if current == 3:
		draw_note()
		return
	label(860,117,470,60,41,TABS[current]).add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	heading(176,"✦")
	match current:
		0:
			for i in Build.KEYS.size():
				var score := int(data[Build.KEYS[i]])
				var y := 211+i*51
				label(884,y,160,40,27,Build.STATS[i]).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
				for j in 10:
					var mark := ColorRect.new()
					mark.color = RED if j < score else Color("51291335")
					place(mark,1065+j*18,y+15,13,12)
				label(1250,y,60,40,28,str(score))
			heading(473,"Talent  ·  "+data.talent)
			var talent := Build.TALENTS.find(data.talent)
			if talent >= 0:
				label(875,523,440,81,24,Build.EFFECTS[talent]).autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			label(852,610,486,84,21,"Défier le destin hors combat\nAprès un échec, dépensez un point pour relancer.\nLe second résultat est définitif.")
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


func unread(note: Dictionary) -> bool:
	return read_notes.get(note.id,"") != Journal.revision(note)

func choose_section(index: int) -> void:
	if section == index and note_index >= 0:
		back_to_list()
		return
	section = index
	note_index = -1
	list_page = 0
	section_changed.emit(section)
	pages.flip(draw_section)
	focus_journal()

func show_note(index: int, last_part := false) -> void:
	if index < 0 or index >= group.size(): return
	note_part = -1 if last_part else 0
	note_index = index
	list_page = index / SPREAD
	var note := group[index]
	if unread(note):
		read_notes[note.id] = Journal.revision(note)
		note_read.emit()
	pages.flip(draw_section)
	focus_journal()

func back_to_list() -> void:
	note_index = -1
	pages.flip(draw_section)
	focus_journal()

func turn_note(step: int) -> void:
	if note_index >= 0:
		if note_part+step >= 0 and note_part+step < parts.size():
			note_part += step
			pages.flip(draw_section)
			focus_journal()
		else:
			show_note(note_index+step,step<0)
	else:
		list_page = clampi(list_page+step,0,(group.size()-1)/SPREAD)
		pages.flip(draw_section)
		focus_journal()

func focus_journal() -> void:
	if is_instance_valid(default_focus):
		default_focus.grab_focus()

func ornament(x: int) -> void:
	var line := Paper.new()
	line.rule = true
	place(line,x,169,480,4)

func tab_for(index: int, fresh: bool) -> void:
	var active := section == index
	var w := 219 if active else 191
	var x := 1368 if active else 1388
	var y := 232+index*125
	var tab := button(x,y,w,tr(SECTIONS[index]),choose_section.bind(index),false,Trim.PAPER,index)
	tab.name = "Section%d" % index
	tab.size.y = 85
	tab.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	tab.add_theme_font_override("font",BOLD)
	tab.add_theme_font_size_override("font_size",24)
	Trim.select(tab,active)
	if fresh:
		tab.tooltip_text = tr("Notes à lire")
		var mark := Paper.new()
		mark.fresh = true
		place(mark,x+4,y,40,85)

func draw_note() -> void:
	default_focus = null
	if notes.is_empty():
		heading(142,"Carnet")
		label(885,326,420,150,28,"Les pages de votre carnet sont encore vierges.").autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		return
	var available := {}
	for note in notes:
		available[note.section] = unread(note) or available.get(note.section,false)
	if not available.has(section):
		section = available.keys().min()
	for index in SECTIONS.size():
		if available.has(index):
			tab_for(index,available[index])
	group = notes.filter(func(n): return n.section == section)
	var start := list_page*SPREAD
	var count := mini(SPREAD,group.size()-start)
	profile.visible = note_index < 0 and count <= ROWS
	portrait.visible = profile.visible
	if note_index >= 0:
		var first := note_index / ROWS * ROWS
		column(257,first,mini(ROWS,group.size()-first))
		detail()
	elif count <= ROWS:
		column(855,start,count)
	else:
		var left := ceili(count*.5)
		column(257,start,left,true)
		column(855,start+left,count-left)
	if note_index < 0 and group.size()>SPREAD:
		navigation(list_page,ceili(float(group.size())/SPREAD))

func column(x: int, start: int, count: int, cover := false) -> void:
	var title := label(x,96,480,60,41,tr("Carnet") if cover else tr(SECTIONS[section]))
	title.add_theme_font_override("font",BOLD)
	ornament(x)
	for row in count:
		var i := start+row
		var note := group[i]
		var y := 193+row*54
		var entry := button(x,y,480,note.title,show_note.bind(i),false,Trim.ROW)
		entry.name = "Entry%d" % i
		entry.alignment = HORIZONTAL_ALIGNMENT_LEFT
		entry.size.y = 52
		var point := 29 + reading_size*3
		while point>29 and BOLD.get_string_size(note.title,HORIZONTAL_ALIGNMENT_LEFT,-1,point).x>422:
			point -= 1
		entry.add_theme_font_size_override("font_size",point)
		if i==note_index:
			Trim.select(entry,true)
			entry.add_theme_font_override("font",BOLD)
		if unread(note):
			var mark := Paper.new()
			mark.fresh = true
			mark.name = "New%d" % i
			place(mark,x,y,44,52)
		if i==note_index or not default_focus:
			default_focus = entry

func detail() -> void:
	var note := group[note_index]
	var title := label(850,96,490,60,36,note.title)
	title.add_theme_font_override("font",BOLD)
	while title.get_minimum_size().x > 490 and title.get_theme_font_size("font_size")>24:
		title.add_theme_font_size_override("font_size",title.get_theme_font_size("font_size")-1)
	title.size.x = 490
	ornament(855)
	var body := label(865,202,460,440,33+reading_size*5)
	body.name = "Note"
	body.add_theme_font_override("font",preload("res://assets/fonts/Caveat.ttf"))
	body.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	body.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.text = note.text
	var minimum := (26 if section == 0 else 22) if reading_size==0 else 28+reading_size*5
	if (section == 0 or reading_size>0) and body.get_minimum_size().y > 440:
		body.position.x = 847
		body.size.x = 496
	while body.get_minimum_size().y > 440 and body.get_theme_font_size("font_size") > minimum:
		body.add_theme_font_size_override("font_size",body.get_theme_font_size("font_size")-1)
	if section == 0 and reading_size == 0:
		var spacing := body.get_theme_constant("line_spacing")
		while body.get_minimum_size().y > 440 and spacing > -6:
			spacing -= 1
			body.add_theme_constant_override("line_spacing",spacing)
	parts = _note_pages(body,note.text)
	if note_part < 0: note_part = parts.size()-1
	body.text = parts[note_part]
	body.size.y = 440
	if parts.size()>1:
		label(1260,152,90,35,23,"%d / %d" % [note_part+1,parts.size()])
	navigation(note_index,group.size())

func _note_pages(body: Label, text: String) -> Array[String]:
	var result: Array[String] = []
	while body.get_minimum_size().y > 440:
		var low := 0
		var high := text.length()
		while high-low>1:
			var mid := (low+high)/2
			body.text = text.left(mid)
			if body.get_minimum_size().y <= 440: low = mid
			else: high = mid
		var cut := maxi(1,maxi(text.rfind(" ",low),text.rfind("\n",low)))
		# Balance the final pair, preferring a complete sentence.
		var target := mini(cut,ceili(float(text.length())/ceili(float(text.length())/cut)))
		var best := cut
		for i in range(maxi(1,target*2/3),cut+1):
			if text[i]=="\n" or (text[i]==" " and text[i-1] in ".!?…»"):
				if best==cut or absi(i-target)<absi(best-target): best = i
		result.append(text.left(best).strip_edges())
		text = text.substr(best).strip_edges()
		body.text = text
	result.append(text)
	return result

func navigation(index: int, total: int) -> void:
	var prev := button(862,672,150,"Précédente",turn_note.bind(-1))
	var next := button(1178,672,150,"Suivante",turn_note.bind(1))
	prev.disabled = index==0 and (note_index<0 or note_part==0)
	next.disabled = index==total-1 and (note_index<0 or note_part==parts.size()-1)
	prev.size.y = 51
	next.size.y = 51
	if note_index >= 0:
		var back := button(1026,672,138,"Liste",back_to_list,true)
		back.size.y = 51
	else:
		label(1026,672,138,51,25,"%d / %d" % [index+1,total])

func can_drink() -> bool:
	return data.potions > 0 and data.pv > 0 and data.pv < data.pv_max

func drink() -> void:
	if can_drink():
		data.potions -= 1
		data.pv = mini(data.pv_max,data.pv+15)
		draw_section()
		healed.emit()
