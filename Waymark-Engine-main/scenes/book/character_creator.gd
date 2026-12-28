extends "res://scenes/book/hunter_book.gd"

signal completed(data: Dictionary)

var build := Build.new()
var hunter := LineEdit.new()
var title: Label
var memory: Label
var custom_unlocked := false
var reset_button: Button
var style: Label
var balance: Label
var talent: Label
var effect: Label
var kit: Label
var sign_button: Button
var rows := []
var selectors := []

func _ready() -> void:
	setup_book()
	title = label(320,512,350,56,41)
	title.add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	title.add_theme_color_override("font_color",RED)
	button(260,521,48,"‹",turn.bind(-1))
	button(682,521,48,"›",turn.bind(1))
	style = label(267,560,456,63,22)
	style.add_theme_color_override("font_color",RED)
	style.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	memory = label(267,628,456,90,22)
	memory.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label(865,102,460,35,22,"L E S   C L O C H E S   D E   K A R N").add_theme_color_override("font_color",RED)
	hunter.placeholder_text = "Nom du chasseur"
	hunter.alignment = HORIZONTAL_ALIGNMENT_CENTER
	hunter.max_length = 24
	var line := StyleBoxFlat.new()
	line.bg_color = Color("ffffff24")
	line.border_width_bottom = 2
	line.border_color = RED
	for state in ["normal","focus"]:
		hunter.add_theme_stylebox_override(state,line)
	hunter.add_theme_color_override("font_placeholder_color",Color("664531"))
	hunter.add_theme_color_override("caret_color",RED)
	place(hunter,920,147,350,46,32)
	hunter.text_changed.connect(func(_value): refresh())
	balance = label(860,199,470,40,26)
	balance.add_theme_color_override("font_color",RED)
	for i in Build.STATS.size():
		var y := 245 + i * 49
		label(875,y,160,42,26,Build.STATS[i]).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		var marks := []
		for j in 8:
			var dot := ColorRect.new()
			place(dot,1030+j*15,y+16,11,11)
			marks.append(dot)
		rows.append([marks,button(1168,y,45,"−",adjust.bind(i,-1)),label(1213,y,54,42,28),button(1267,y,45,"+",adjust.bind(i,1))])
	talent = label(920,497,350,42,28)
	talent.add_theme_color_override("font_color",RED)
	effect = label(855,541,480,38,21)
	kit = label(920,583,350,42,21)
	for delta in [-1,1]:
		var x := 875 if delta < 0 else 1267
		var glyph := "‹" if delta < 0 else "›"
		selectors.append(button(x,497,45,glyph,cycle.bind(delta,true)))
		selectors.append(button(x,583,45,glyph,cycle.bind(delta,false)))
	reset_button = button(875,663,147,"Réinitialiser",reset)
	sign_button = button(1039,663,273,"Signer le contrat",submit,true)
	refresh()


func turn(delta: int) -> void:
	pages.flip(func():
		build.index = posmod(build.index+delta,Build.PROFILES.size() if custom_unlocked else Build.CUSTOM)
		refresh())

func adjust(i: int, delta: int) -> void:
	build.change(i,delta)
	refresh()

func cycle(delta: int, is_talent: bool) -> void:
	if is_talent:
		build.custom_talent = posmod(build.custom_talent+delta,Build.TALENTS.size())
	else:
		build.custom_kit = posmod(build.custom_kit+delta,Build.KITS.size())
	refresh()

func reset() -> void:
	build.allocations[build.index] = Build.BASE[build.index].duplicate()
	if build.index == Build.CUSTOM:
		build.custom_kit = 0
		build.custom_talent = 0
	refresh()

func refresh() -> void:
	var p := build.index
	art.set_shader_parameter("landscape_region",Vector4((p%3)/3.0,floorf(p/3.0)*0.5,1.0/3,0.5))
	title.text = Build.PROFILES[p]
	memory.text = Build.MEMORIES[p]
	style.text = Build.STYLES[p]
	var custom := p == Build.CUSTOM
	reset_button.visible = custom
	sign_button.position.x = 1039 if custom else 958
	var left := build.remaining()
	balance.text = "%d point%s à répartir    ·    %d PV" % [left,"s" if left > 1 else "",build.health()] if custom else "%d points de vie" % build.health()
	for i in rows.size():
		var row: Array = rows[i]
		var score: int = build.allocations[p][i]
		for j in 8:
			row[0][j].color = (INK if j < Build.BASE[p][i] else RED) if j < score else Color("51291335")
		row[1].visible = custom
		row[3].visible = custom
		row[1].disabled = score == Build.BASE[p][i]
		row[2].text = str(score)
		row[3].disabled = left == 0 or score == 8
	for arrow in selectors:
		arrow.visible = p == Build.CUSTOM
	talent.text = Build.TALENTS[build.talent()]
	effect.text = Build.EFFECTS[build.talent()]
	kit.text = "  ·  ".join(Build.KITS[build.kit()])
	sign_button.disabled = left > 0 or not build.valid_name(hunter.text)
	sign_button.text = "Répartir les points" if left else ("Signer le contrat" if build.valid_name(hunter.text) else "Indiquer un nom")

func submit() -> void:
	var data := build.character(hunter.text)
	if not data.is_empty() and (build.index != Build.CUSTOM or custom_unlocked):
		completed.emit(data)
