extends Control

signal finished(target: String)
const Duel = preload("res://scripts/combat/hunter_duel.gd")
const RULES := """[b]Lancer le D20[/b]
Cliquez sur le dé ivoire ou faites-le glisser puis relâchez. Le dé noir appartient à l’adversaire.
[b]Attaque[/b]
D20 + Agilité contre 8 + Agilité adverse. Votre frappe puissante perd 4 de précision et multiplie les dégâts par 1,5. Un 20 double les dégâts. Sur un 1, la cible riposte à demi-puissance.
[b]Défense[/b]
L’ennemi annonce ses attaques puissantes (35 %). Elles doublent ses dégâts sans malus de précision. La garde réduit les dégâts de 70 % après armure. Contre une puissante, vous ripostez aussi à demi-dégâts si vous tenez encore debout. L’esquive remplace le jet adverse. Atteignez 10 + Agilité adverse pour éviter le coup. Sur un 1, dégâts × 1,5. Contre une puissante, esquive à +4 et riposte à pleine puissance en cas de réussite. Contre une attaque normale, riposte à demi-dégâts sur un 20 ou avec le talent Riposte.
[b]Autres choix[/b]
Une potion rend 15 PV et coûte un tour. La fuite utilise le seuil d’esquive. Un 1 donne à l’ennemi un coup normal supplémentaire. Chaque tentative de dialogue est unique."""
var panel: CombatPanel
var effects := preload("res://scenes/combat/duel_effects.gd").new()
var duel: Duel
var die := preload("res://scenes/combat/hunter_die.gd").new()
var buttons := Control.new()
var headline: Label
var note: Label
var info: Label
var tip: Label
var action := ""
var replies := 0
var lost_hp := 0
var finishing_move := ""
var session
var last := ""

func caption(y: int, width: int, point: int) -> Label:
	var item := Label.new()
	add_child(item)
	item.position = Vector2(640-width/2.0,y)
	item.size = Vector2(width,72)
	item.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	item.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	item.add_theme_font_override("font",preload("res://assets/fonts/EBGaramond-Bold.ttf"))
	item.add_theme_font_size_override("font_size",point)
	item.add_theme_color_override("font_color",Color("ffe7b5"))
	item.add_theme_color_override("font_shadow_color",Color.BLACK)
	item.add_theme_constant_override("shadow_offset_y",2)
	return item

func start() -> void:
	panel._phase = CombatPanel.Phase.WAIT
	for node in [panel._action,panel._die_a,panel._die_b,panel._caption,panel._summary,panel._round_label]:
		node.hide()
	headline = caption(89,460,37)
	note = caption(139,418,23)
	info = caption(602,832,25)
	tip = caption(187,392,21)
	tip.hide()
	add_child(buttons)
	add_child(die)
	die.landed.connect(landed)
	effects.setup(self)
	retry()

func retry() -> void:
	effects.reset()
	clear()
	panel._history.show()
	panel._help.show()
	duel.reset()
	lost_hp = 0
	finishing_move = ""
	panel._history_lines.clear()
	panel._art.material.set_shader_parameter("defeated",0.0)
	panel._player.setup(duel.hero.nom,duel.hero.pv,duel.hero.pv_max,duel.hero.agilite,duel.hero.force,null)
	panel._enemy.setup(duel.foe.name,duel.foe.pv,duel.foe.pv_max,duel.foe.agilite,duel.foe.force,null)
	last = "%s   ·   %s   ·   %d dégâts avant armure" % [duel.hero.arme,duel.hero.talent,duel.hero.force+Duel.WEAPONS.get(duel.hero.arme,2)]
	sync()
	info.text = ""
	if duel.opening:
		clear()
		headline.text = "Embuscade" if duel.config.get("initiative") == "ambush" else "Initiative adverse"
		note.text = duel.hint()
		replies = 1
	panel.present()

func begin_turn() -> void:
	if duel.opening:
		panel._after(0.9,enemy_turn)
	else:
		effects.announce()

func sync() -> void:
	panel._player.update_hp(duel.hero.pv)
	panel._enemy.update_hp(duel.foe.pv)
	var portraits := 1 if duel.config.get("leader_portrait",false) else maxi(1,duel.count_alive())
	panel._art.material.set_shader_parameter("standing",portraits)

func clear() -> void:
	tip.hide()
	for child in buttons.get_children():
		buttons.remove_child(child)
		child.queue_free()
	die.hide()

func option(title: String, x: int, y: int, callback: Callable, enabled := true, wide := false, gold := false) -> void:
	var b := DuelButton.new()
	b.kind = DuelButton.Kind.GOLD if gold else DuelButton.Kind.OUTLINE
	b.text = title
	b.position = Vector2(x,y)
	b.size = Vector2(354 if wide else 176,54)
	b.disabled = not enabled
	if not enabled: b.modulate.a = 0.42
	buttons.add_child(b)
	b.pressed.connect(callback)

func menu(dialogue := false) -> void:
	clear()
	if panel.intro.finished and not effects.reduced(): panel.intro.show()
	headline.text = "Parlementer" if dialogue else "Assaut %d" % duel.turn
	if not dialogue and duel.config.get("leader_portrait",false):
		var count := duel.count_alive()
		var label: String = duel.config.get("group_singular","bandit") if count == 1 else duel.config.get("group_plural","bandits")
		headline.text += "  ·  %d %s" % [count,label]
	note.add_theme_font_size_override("font_size",23)
	note.text = "%d couronnes" % duel.hero.couronnes if dialogue else duel.hint()
	info.text = last
	tip.text = duel.config.get("first_tip","").replace(". Esquive", ".\nEsquive")
	tip.visible = duel.turn == 1 and not dialogue and not tip.text.is_empty()
	var warning: bool = duel.heavy and not dialogue and duel.config.has("gesture")
	if warning:
		headline.text = "Attention !"
		note.text = duel.config.gesture
		var font := note.get_theme_font("font")
		var point := 23
		while point>17 and font.get_string_size(note.text,HORIZONTAL_ALIGNMENT_LEFT,-1,point).x>note.size.x-4:
			point -= 1
		note.add_theme_font_size_override("font_size",point)
	panel._art.material.set_shader_parameter("poised",0.0 if effects.reduced() else (2.0 if duel.heavy else 1.0))
	if dialogue:
		var y := 202
		for key in Duel.TALK:
			if not duel.talks().has(key): continue
			var detail := "%d pièces" % duel.talks()[key].price if key == "Corrompre" else ("seuil %d" % duel.test(key).y if duel.needs_die(key) else "preuve")
			if key == "Reddition" and duel.foe.pv*3 > duel.foe.pv_max: detail = "seuil de 1/3 PV"
			if key in duel.used: detail = "déjà tenté"
			option(key+"  ·  "+detail,463,y,choose.bind(key),duel.available(key),true)
			y += 64
		option("Retour",463,y,menu,true,true)
		return
	var actions := ["Attaque","Puissante","Défense","Esquive","Potion","Fuite"]
	for i in actions.size():
		var key: String = actions[i]
		if duel.config.has("first_tip") and not duel.available(key): continue
		var title := key if key != "Potion" else "Potion  ·  %d" % duel.hero.potions
		if key == "Esquive" and duel.evasion_bonus(): title = "Esquive  +%d" % duel.evasion_bonus()
		var gold: bool = key in ["Défense","Esquive"] if warning else key=="Attaque"
		option(title,454+196*(i%2),(272 if tip.visible else 222)+74*floori(i/2.0),choose.bind(key),duel.available(key),false,gold)
	if not duel.talks().is_empty():
		option("Dialogue",463,444,menu.bind(true),duel.available("Dialogue"),true)

func choose(key: String) -> void:
	if panel.presenting or not duel.available(key): return
	panel.intro.hide()
	clear()
	action = key
	note.add_theme_font_size_override("font_size",23)
	if key == "Défense": effects.raised = true
	panel._art.material.set_shader_parameter("poised",0.0)
	headline.text = key
	if key == "Ennemi":
		headline.text = "Attaque adverse"
	if not duel.needs_die(key):
		note.text = ""
		apply(0)
		return
	var test := duel.test(key)
	note.text = "D20 %+d   ·   seuil %d" % [test.x,test.y]
	info.text = ("Frappe puissante" if duel.heavy else "Frappe normale") if key == "Ennemi" else "Maintenez le clic sur le dé, faites un geste puis relâchez."
	die.prepare(key == "Ennemi")

func landed(face: int) -> void:
	var test := duel.test(action)
	var detail := "%d %+d = %d   ·   seuil %d" % [face,test.x,face+test.x,test.y]
	info.text = detail
	if face in [1,20]:
		info.text = ("Échec critique  ·  " if face == 1 else "Réussite critique  ·  ")+detail
	info.modulate.a = 0
	create_tween().tween_property(info,"modulate:a",1.0,0.28)
	panel._after(0.75,apply.bind(face))

func apply(face: int) -> void:
	# The result has been visible for 0.75 s. Keep the roll in the log.
	die.hide()
	panel.intro.hide()
	var before: int = duel.hero.pv
	var enemy_before: int = duel.foe.pv
	var guarded: bool = action == "Ennemi" and duel.guard
	var result := duel.resolve(action,face)
	lost_hp += maxi(0,before-duel.hero.pv)
	var contact := _at_contact.bind(face,result)
	var dodge: bool = action == "Esquive" and before == duel.hero.pv
	if action not in ["Ennemi","Attaque","Puissante","Esquive"]:
		contact.call()
		return
	var direction := -1.0 if action in ["Ennemi","Esquive"] else 1.0
	var hit: bool = duel.hero.pv < before or duel.foe.pv < enemy_before
	var counter: bool = hit and ((direction > 0) != (duel.foe.pv < enemy_before))
	var heavy := action == "Puissante" or (direction < 0 and duel.heavy)
	var damage: int = before - duel.hero.pv + enemy_before - duel.foe.pv
	if duel.foe.pv <= 0:
		finishing_move = "riposte" if counter else ("critique" if face == 20 else action)
	if counter:
		var received: int = before - duel.hero.pv if guarded else 0
		var reply := _counter.bind(-direction,face,damage-received,contact,guarded)
		effects.strike(direction,received>0,heavy,_first_contact.bind(guarded,received,reply),received,face==20,dodge)
	else:
		var critical := face == 20 or (action == "Esquive" and face == 1)
		if guarded: contact = _guard_contact.bind(hit,contact)
		effects.strike(direction,hit,heavy,contact,damage,critical,dodge)

func _guard_contact(hit: bool, contact: Callable) -> void:
	effects.block(hit)
	contact.call()

func _first_contact(guarded: bool, received: int, reply: Callable) -> void:
	if guarded:
		effects.block(received>0)
		if received>0: info.text = "Garde  ·  −%d PV" % received
	# Laisser finir le coup reçu avant de répondre.
	panel._after(.35 if action == "Esquive" else .62,reply)

func _counter(direction: float, face: int, damage: int, contact: Callable, guarded: bool) -> void:
	headline.text = "Votre riposte" if direction > 0 else "Riposte adverse"
	note.text = "Esquive réussie" if action == "Esquive" else ("Garde" if guarded and face != 1 else "Échec critique")
	effects.strike(direction,true,false,contact,damage,action == "Esquive" and face == 20,false)

func _at_contact(face: int, result: Dictionary) -> void:
	if action != "Ennemi": replies = result.replies
	last = result.message
	if face in [1,20] and action in ["Ennemi","Attaque","Puissante","Esquive"]:
		last = "%d naturel  ·  %s" % [face,last]
	panel._history.show()
	panel._help.show()
	panel._history_lines.push_front("%d · %s  %s\n%s" % [duel.turn,headline.text,info.text if face else "",last])
	info.text = last
	sync()
	if duel.foe.pv <= 0 or duel.hero.pv <= 0:
		end_duel()
	else:
		panel._after(1.10,advance)

func enemy_turn() -> void:
	replies -= 1
	choose("Ennemi")

func advance() -> void:
	if duel.destination != "":
		panel.open_journal(action,lost_hp,duel.hero.pv_max,leave.bind(duel.destination))
	elif duel.foe.pv <= 0 or duel.hero.pv <= 0:
		end_duel()
	elif replies > 0:
		if action == "Ennemi": duel.heavy = false
		enemy_turn()
	else:
		if not duel.opening: duel.turn += 1
		duel.opening = false
		duel.prepare()
		effects.announce()

func end_duel() -> void:
	clear()
	var won: bool = duel.foe.pv <= 0
	var target: String = duel.config.victory_next if won else duel.config.defeat_next
	var scene := StoryLoader.get_scene(target)
	panel._art.material.set_shader_parameter("defeated",1.0 if won else -1.0)
	headline.text = "Victoire" if won else "Défaite"
	note.text = scene.get("end",{}).get("title","")
	if not won and (scene.get("end",{}).get("type") == "death" or (duel.lethal() and duel.config.has("death_text"))):
		note.text = "Vous avez succombé à vos blessures."
		effects.finish("mort",panel.show)
		info.text = "Vous retrouverez vos PV et vos objets du début du duel." if duel.config.has("death_text") or scene.get("end",{}).get("narrate",false) else scene.get("text",last)
		var y := 222
		option("Recommencer le combat",463,y,retry,true,true)
		if session and session.options.get("saves",false) and not session.preview:
			if session.has_auto():
				y += 74
				option("Reprendre avant le combat",463,y,load_game.bind("auto"),true,true)
			if FileAccess.file_exists(session.file_path):
				y += 74
				option("Charger la sauvegarde",463,y,load_game,true,true)
		option("Recommencer l’aventure",463,y+74,leave.bind(""),true,true)
	else:
		if not won:
			duel.hero.pv = maxi(1,duel.config.get("recovery",1))
			EffectRunner.apply_effects(duel.config.get("defeat_effects",[]),duel.hero)
		effects.finish("victoire" if won else "défaite",leave.bind(target))

func load_game(slot := "manual") -> void:
	if session.folio_menu:
		session.menu._load_slot(slot)
	elif session._load_save(slot):
		if is_instance_valid(self) and panel.hunter == self: panel.hide_combat()
	else: info.text = "Sauvegarde incompatible."

func leave(target: String) -> void:
	panel.hide_combat()
	finished.emit(target)
