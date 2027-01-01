extends ColorRect

signal resolved(success: bool, face: int)
const Build = preload("res://scripts/modules/hunter_build.gd")
const LEVELS := {6:"Très facile",9:"Facile",12:"Moyen",15:"Difficile",18:"Très difficile",22:"Exceptionnel"}
var stage := Control.new()
var die := preload("res://scenes/combat/hunter_die.gd").new()
var status: Label
var terms: Label
var keep: Button
var fate: Button
var data: Dictionary
var roll: Dictionary
var bonus := 0
var breakdown := ""
var rerolled := false
var face := 0
var success := false
var done := false

static func stat_name(check: Dictionary) -> String:
	var i := Build.KEYS.find(check.get("stat",""))
	return Build.STATS[i] if i >= 0 else "Épreuve"

static func automatic(check: Dictionary, vars: Dictionary) -> bool:
	return check.has("proof") and bool(vars.get(check.proof,false))

static func prefix(check: Dictionary, vars: Dictionary) -> String:
	if automatic(check,vars): return "Preuve acquise  ·  "
	var level := "Très facile"
	for threshold in LEVELS:
		if check.difficulty - check.get("modifier",0) >= threshold: level = LEVELS[threshold]
	return "%s · %s  ·  " % [stat_name(check),level]

static func succeeds(result: int, modifier: int, threshold: int) -> bool:
	return result == 20 or (result != 1 and result+modifier >= threshold)

func line(y: int, pt: int, title: String) -> Label:
	var item := Label.new()
	item.text = title
	item.position = Vector2(115,y)
	item.size = Vector2(1050,60)
	item.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	item.add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	item.add_theme_font_size_override("font_size",pt)
	item.add_theme_color_override("font_color",Color("f7deac"))
	stage.add_child(item)
	return item

func option(x: int, caption: String, callback: Callable) -> Button:
	var b := DuelButton.new()
	b.position = Vector2(x,574)
	b.size = Vector2(303,62)
	b.text = caption
	b.hide()
	b.pressed.connect(callback)
	stage.add_child(b)
	return b

func _ready() -> void:
	set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	color = Color("090e10e9")
	add_child(stage)
	stage.size = Vector2(1280,720)
	resized.connect(fit)
	fit()
	var stat := stat_name(roll)
	bonus = int(data.get(roll.get("stat",""),0))
	breakdown = "%s %+d" % [stat,bonus]
	var adjustment := int(roll.get("modifier",0))
	if adjustment != 0:
		bonus += adjustment
		breakdown += "   ·   Ajustement %+d" % adjustment
	for slot in ["talent","arme","armure","accessoire"]:
		var item: String = data.get(slot,"")
		var amount := int(roll.get("bonuses",{}).get(item,0))
		if amount:
			bonus += amount
			breakdown += "   ·   %s %+d" % [item,amount]
	var required := clampi(int(roll.difficulty)-bonus,2,20)
	line(51,43,stat)
	line(104,24,"Seuil %d   ·   %s" % [roll.difficulty,breakdown])
	line(148,30,"Il vous faut un 20." if required == 20 else "Il vous faut %d ou plus sur le dé." % required).name = "Target"
	terms = line(478,25,"Cliquez sur le dé ou faites-le glisser puis relâchez.")
	status = line(509,32,"")
	keep = option(323,"Accepter le résultat",finish)
	fate = option(654,"Relancer · 1 Destin",reroll)
	fate.kind = DuelButton.Kind.OUTLINE
	stage.add_child(die)
	die.bounds = Rect2(85,199,1110,268)
	die.landed.connect(landed)
	die.prepare(false)

func fit() -> void:
	stage.scale = Vector2.ONE*minf(size.x/1280,size.y/720)
	stage.position = ((size-stage.size*stage.scale)/2).round()

func landed(result: int) -> void:
	if done or face: return
	face = result
	success = succeeds(face,bonus,roll.difficulty)
	terms.position.y = 459
	terms.text = "Dé %d   ·   %s" % [face,breakdown]
	terms.modulate.a = 0
	var tween := create_tween()
	tween.tween_property(terms,"modulate:a",1.0,0.3)
	await tween.finished
	var outcome := "Réussite" if success else "Échec"
	if face in [1,20]: outcome += " critique"
	status.text = "Total %d   ·   %s" % [face+bonus,outcome]
	status.add_theme_color_override("font_color",Color("ace1bf") if success else Color("ffa586"))
	if roll.get("practice", false) or (success and not rerolled):
		keep.position.x = 488
		keep.show()
		keep.grab_focus()
	elif rerolled or data.destin <= 0:
		await get_tree().create_timer(1.5).timeout
		finish()
	else:
		keep.show()
		fate.show()
		line(639,22,"Destin  %d / 3     ·     Le second résultat est définitif." % data.destin).name = "FateHelp"
		keep.grab_focus()

func reroll() -> void:
	if done or rerolled or data.destin <= 0 or not fate.visible: return
	rerolled = true
	stage.get_node("FateHelp").hide()
	data.destin -= 1
	face = 0
	keep.hide()
	fate.hide()
	status.text = ""
	terms.position.y = 478
	terms.text = "Le destin vacille. Lancez votre dernier dé."
	die.pivot_offset = die.size/2
	die.prepare(false)
	var tween := create_tween().set_parallel()
	tween.tween_property(die,"rotation",0.0,0.58).from(TAU)
	tween.tween_property(die,"scale",Vector2.ONE,0.58).from(Vector2(0.25,0.25)).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func finish() -> void:
	if done or not face: return
	done = true
	hide()
	resolved.emit(success,face)
	queue_free()
