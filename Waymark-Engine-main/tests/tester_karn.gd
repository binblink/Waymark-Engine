extends Node

const GAME := preload("res://scenes/story/game_demo.tscn")
const LABELS := {
	"i1_aldren":"Frère Aldren · le livre",
	"i2_lettres":"Gaspard · les vingt-sept lettres",
	"i3_boiserie":"Le mercenaire · les traits",
	"boiserie_lise":"Le mercenaire · le nom de Lise",
	"i3_perrine":"Perrine · les trois coups",
	"i3_courrier":"Perrine · rendre la sacoche",
	"perrine_roux":"Perrine · la tournée des Roux",
	"i3_reponse":"Perrine · la tache sur le cuir",
	"i3_abri":"Une nuit au-dessus de la boutique",
	"perrine_berthe":"Perrine · sacoche à l’auberge",
	"i3_dix_huit":"La dix-huitième nuit",
	"i3_reprise":"La rue reprend vie",
	"i3_ligne":"La ligne après Colin",
	"i3_palier":"Fin du chapitre III · deux points",
	"i3_matin_karn":"Karn · le matin du jour 6",
	"i4_nef":"IV · La dernière sonnerie",
	"i4_appel":"Les mains du Sonneur",
	"i4_pilier":"Le Sonneur · les trois approches",
	"i4_attente":"Constance · les trois jours",
	"i1_emprunts":"Aldren · les lectures de Gaspard",
	"i2_registre":"Margot · les versements",
	"i4_seuil":"Le seuil · avec la fiole",
	"seuil_sans_fiole":"Le seuil · sans la fiole",
	"i4_duel":"Le Sonneur · duel",
	"i4_poutres":"Au sommet de la tour",
	"i4_constance":"Constance",
	"i4_meche":"La mèche de cheveux",
	"i4_berceuse":"Le deuxième refrain",
	"i4_garcon":"Dix-neuf ans",
	"i4_bilan":"Ce qui manque",
	"i4_carnet":"Les trois lignes du Sanglier",
	"i4_choix":"Le choix au clocher",
	"clocher_complet":"Au clocher · les cinq voies",
	"clocher_incomplet":"Au clocher · sans livre ni remède",
	"clocher_refus":"Le refus après la vision",
	"i4_rupture":"La vision des chaînes",
	"i4_tirage":"Le tirage · la preuve",
	"i4_regard":"Regarder le garçon en face",
	"i4_solde_haut":"La mèche · retour du clocher",
	"i4_poignets":"Le gardien du pacte · les poignets",
	"i4_tresse":"Colin · la tresse jaune",
	"i4_pierre":"Constance · le jardin",
	"i4_lecture":"Les noms de Karn",
	"i4_portes":"Le poids de la vérité · les portes",
	"i4_marche":"Le dernier sonneur · le chasseur",
	"i4_panneau":"Le Silence de Brumeval · le panneau",
	"i4_jugement":"Le jugement d’Aldren",
	"i4_metier":"La dernière page du chasseur",
	"i4_retour":"Le mercenaire · jour 6",
	"retour_garcon":"Le mercenaire · le choix du garçon",
	"i3_sept":"Éléonore à la lampe",
	"i3_chaise":"La chaise chez Ysilde",
	"i3_noms":"Les sept noms du carnet",
	"noms_libre":"Éléonore · le garçon libéré",
	"i3_vivant":"Germain · six seaux",
	"i3_vergers":"Les vergers · la vraie pomme",
	"i3_vers":"L’inscription du premier gardien",
	"i3_signature":"Le premier signataire",
	"i3_clocher":"Le choix d’Éléonore",
	"i3_sa_place":"La relève de Constance",
	"i3_rentrer":"Le mercenaire · solde à payer",
	"retour_registre":"Le mercenaire · solde cédé",
	"retour_sans_livre":"Le mercenaire · sans registre",
	"i3_remonter":"Retour à la lumière",
	"medecin_manche":"Anselme · la manche et la fiole",
	"medecin_porte":"Anselme · jusqu’à sa porte",
	"medecin_route":"Anselme · sans médaillon ni fiole",
	"i3_releve":"Colin · le rempart",
	"i3_pommes":"Les pommes rouges",
	"i3_etal":"L’étal de pommes",
	"i3_escalier":"L’entrée des catacombes",
	"i1_caisse":"Péage · les trois reçus",
	"forge_remise":"Forge · remise du Chasseur",
	"forge_comptant":"Forge · acheter sans jet",
	"i3_paves":"Karn · les pavés",
	"i3_ordonnance":"Karn · les signatures",
	"i3_empreintes":"Karn · l’homme au seau",
	"malle_caisse":"Lise · la caisse gardée",
	"potion_gue":"Ysilde · les douze couronnes des loups",
	"i2_palier":"Fin du chapitre II · deux points",
	"i3_aube":"Jour 5 · le refuge",
	"i3_chemins":"Le choix de la route",
	"i3_poste":"Marrek · au poste",
	"i3_lisiere":"Marrek · à la lisière",
	"i3_feuille":"Les oignons",
	"i3_ravin":"Le ravin · arrivée directe",
	"ravin_retard":"Le ravin · après les écuries",
	"i3_chasseuse":"Le ravin · duel",
	"i3_rue":"Karn · au seuil de la ville",
	"i3_pain":"Karn · la marchande",
	"i3_ordre":"L’ordre de Mortemer",
	"marrek_copie":"Marrek · copie conservée",
	"i3_garde_route":"Marrek · combat au poste",
	"i3_garde_foret":"Marrek · embuscade en forêt",
	"clocher_vide":"Le clocher vide",
	"i1_lest":"Tobin · les pierres",
	"i2_gue":"La cabane à la lisière",
	"i2_clou":"Le moulin · la chambre",
	"i2_chemise_bleue":"Le garçon dans la cellule",
	"i2_boite":"Gaspard · la chanson",
	"i2_recette":"Le remède de Karn",
	"i2_matin_quatre":"Jour 4 · chez Ysilde",
	"sortie_surveillee":"Lise · fouille après l’évasion",
	"piste_aubin":"Le col · les pieds nus",
	"recu_paye":"Le reçu · six couronnes",
	"i2_voiture":"Lise · la voiture",
	"i2_grilles":"Jour 4 · les grilles du manoir",
	"i2_salon":"Gaspard · la visite",
	"i2_livraison":"Le manoir · infiltration",
	"i2_garde_veyr":"Le garde des Veyr · combat",
	"i2_offres":"Le registre · négociation",
	"i2_doyen":"Mortemer · les mêmes égards",
	"i2_hommes":"La patrouille · discussion",
	"patrouille_copie":"La patrouille · copie de l’ordre",
	"i2_patrouille":"La patrouille · combat",
	"i2_retour_veyr":"Le retour chez Ysilde",
	"i2_ligne_vide":"Nuit 17 · la ligne vide",
	"i2_carte_quatre":"Jour 4 · avant les grilles",
	"i2_huile":"Le marchand de reçus",
	"i2_enclos":"Le sentier des bergers",
	"i2_meute":"Les deux loups · combat",
	"i2_hauteurs":"Vers le manoir",
	"i2_releve_poste":"La couturière · la relève",
	"i2_perron":"Lise · la malle sur le perron",
	"i2_pillards":"Lise · combat dans la ruelle",
	"i2_plateau":"Aldren · la cuillère",
	"depart_sans_copie":"La couturière · entendu sans copie",
	"i2_main":"La couturière · au départ",
	"i2_berge_gue":"Colin · le registre",
	"i2_lisiere":"Sur les traces d’Aubin",
	"souper_evasion":"Ysilde · après l’évasion",
	"souper_constance":"Ysilde · après le prisonnier",
	"i2_abri":"Nuit 16 · chez Ysilde",
	"i2_lit":"Ysilde · le mur des noms",
	"i2_crue":"Le sauvetage au gué",
	"i2_carte":"Jour 3 · sur la place",
	"i2_moulin":"Jour 3 · les deux alliances",
	"i2_lavoir":"Jour 3 · la voix du lavoir",
	"i2_aubin":"Jour 3 · chez Aubin",
	"i2_matin_trois":"Chapitre II · le petit déjeuner",
	"i2_sacoche":"Perrine · la sacoche",
	"i2_mortier":"Ysilde · la cabane",
	"i2_fiches":"Le mur des noms",
	"i2_trois":"La lettre d’Éléonore",
	"i2_avance":"L’avance · décider du contrat",
	"i2_depart":"Confirmer le départ",
	"i2_reponse":"La promesse à Ysilde",
	"retour_promesse":"Retour · parole donnée",
	"i2_retour":"Retour · sans promesse",
	"i2_cinquante":"Fin · Cinquante couronnes",
	"i1_carte":"Marché · les trois détours",
	"forge_marche":"Forge · négocier une épée",
	"i1_peage":"Route du sud · le péage",
	"i1_refus_route":"Péage · face au chef",
	"i1_echappee":"Péage · après la fuite",
	"i1_bandits":"Péage · combat",
	"i1_forge":"Forge · les deux commandes",
	"i1_gabarit":"Forge · mesurer les bandes",
	"i1_rembourser":"Forge · choisir le remboursement",
	"i1_essai":"Colin · attaque",
	"i1_parade":"Colin · défense",
	"i1_moulin":"Moulin · les alliances",
	"carte_souper":"Carte · avant le souper",
	"i1_souper":"Le Sanglier · deuxième soir",
	"i1_reveil_cloches":"Le réveil · les cloches",
	"i1_palier":"Fin du chapitre I · progression",
	"i1_parvis":"Église · avant le cimetière",
	"parvis_apres_tobin":"Église · après le cimetière",
	"i1_signet":"Le signet d’Éléonore",
	"i1_carte_karn":"Aldren · la carte de Karn",
	"i1_corde":"Tobin · après le clocher",
	"relais_menace":"Colin · après la menace",
	"i1_garcon":"La convocation",
	"i1_grille":"Cimetière · grille",
	"i1_dates":"Tobin · entre les tombes",
	"dates_dehors":"Tobin · hors du cimetière",
	"i1_marrek":"Capitaine Marrek",
	"carte_apres_colin":"Carte · exercice terminé",
	"i1_relais":"Colin · retour à la grille",
	"i1_place":"Marché · avant la carte",
	"i1_couturiere":"Marché · couturière",
	"i1_exercice":"Colin · entraînement",
	"i1_marche":"Marché · arrivée",
	"i1_matin":"Réveil",
	"i1_gaspard":"Gaspard",
	"i1_arrivee":"Auberge",
	"p_route":"Prologue",
	"p_sanglier":"Prologue · le sanglier",
	"p_duel":"Prologue · la charge",
	"p_chute":"Prologue · la chute",
	"p_porte":"Prologue · la porte de Brumeval"
}
var states: Dictionary
var game
var selector := OptionButton.new()
var bar := HBoxContainer.new()

func _ready() -> void:
	if not OS.has_feature("editor"):
		return
	states = JSON.parse_string(FileAccess.get_file_as_string("res://tests/karn_checkpoints.json"))
	for pair in [["i1_emprunts","i1_prets"],["i2_registre","i2_carte"],["i4_pilier","i4_seuil"],["i4_attente","i4_voix"]]:
		states[pair[0]] = states[pair[1]].duplicate(true)
		states[pair[0]].scene = pair[0]
	states.i1_emprunts.vars.lecture_prets = 1
	states.i4_attente.vars.approche_sonneur = "attente"
	states.perrine_roux = states.i3_courrier.duplicate(true)
	states.perrine_roux.vars.merge({"sacoche_perrine":1,"courrier_examine":1},true)
	states.perrine_berthe = states.i3_courrier.duplicate(true)
	states.perrine_berthe.vars.sacoche_perrine = 0
	states.noms_libre = states.i3_noms.duplicate(true)
	states.noms_libre.vars.merge({"choix_garcon":"libre","garcon_entendu":0},true)
	states.i3_rentrer = states.i3_clocher.duplicate(true)
	states.i3_rentrer.scene = "i3_rentrer"
	states.i3_rentrer.vars.solde_abandonne = 0
	states.retour_registre = states.i3_rentrer.duplicate(true)
	states.retour_registre.vars.merge({"solde_abandonne":1,"registre":1,"voie_registre":"negociation"},true)
	states.retour_sans_livre = states.i3_rentrer.duplicate(true)
	states.retour_sans_livre.vars.merge({"registre":0,"voie_registre":"","fiole_ysilde":0,"fiole_refusee":0,"fiole_presentee":0},true)
	for id in ["i2_moulin","i2_lavoir","i2_aubin","i2_plateau"]:
		var visit: Dictionary = states.i2_carte.duplicate(true)
		visit.scene = id
		states[id] = visit
	states.i2_clou = states.i2_moulin.duplicate(true)
	states.clocher_vide = states.i1_cloche.duplicate(true)
	states.clocher_vide.scene = "i1_etriers"
	states.clocher_vide.vars.merge({"attache_vue":1,"ordre_cloche":0},true)
	states.i2_clou.scene = "i2_clou"
	states.i2_clou.vars.sort_alliances = "acte"
	states.i2_chemise_bleue = states.i2_plateau.duplicate(true)
	states.i2_chemise_bleue.scene = "i2_chemise_bleue"
	states.i2_chemise_bleue.vars.merge({"rencontre_garcon":1,"aldren_absent":0},true)
	for id in ["i2_huile","i2_enclos","i2_meute","i2_empreinte"]:
		var fourth: Dictionary = states.i2_carte_quatre.duplicate(true)
		fourth.scene = id
		if id == "i2_meute":
			fourth.vars.combat_loups = 1
		states[id] = fourth
	states.ravin_retard = states.i3_ravin.duplicate(true)
	states.ravin_retard.vars.merge({"passage_ecuries":1,"issue_marrek":"arrestation"},true)
	states.seuil_sans_fiole = states.i4_seuil.duplicate(true)
	states.seuil_sans_fiole.vars.merge({"fiole_ysilde":0,"fiole_refusee":1,"fiole_presentee":0},true)
	states.i4_duel = states.seuil_sans_fiole.duplicate(true)
	states.i4_duel.scene = "i4_duel"
	states.i4_garcon = states.i4_voix.duplicate(true)
	states.i4_garcon.scene = "i4_garcon"
	states.i4_garcon.vars.merge({"choix_garcon":"voyage","rencontre_garcon":1},true)
	states.clocher_complet = states.i4_choix.duplicate(true)
	states.clocher_complet.vars.merge({"choix_garcon":"voyage","rencontre_garcon":1,"registre":1,"fiole_ysilde":1},true)
	states.i4_poignets = states.clocher_complet.duplicate(true)
	states.i4_poignets.scene = "i4_poignets"
	EffectRunner.apply_effects(StoryLoader.get_scene("i4_seul").choices[0].effects,states.i4_poignets.vars,states.i4_poignets.flags)
	states.i4_marche = states.i4_choix.duplicate(true)
	states.i4_marche.scene = "i4_marche"
	states.i4_marche.vars.fin_karn = "sonneur"
	EffectRunner.apply_effects(StoryLoader.get_scene("i4_serment").choices[0].effects,states.i4_marche.vars,states.i4_marche.flags)
	states.i4_lecture_carnet = states.i4_marche.duplicate(true)
	states.i4_lecture_carnet.scene = "i4_lecture_carnet"
	for id in ["i4_dedans","i4_panneau"]:
		states[id] = states.i4_choix.duplicate(true)
		states[id].scene = id
		states[id].vars.merge({"fin_karn":"silence","chaines_vues":1},true)
	states.i4_rupture = states.clocher_complet.duplicate(true)
	states.i4_rupture.scene = "i4_rupture"
	states.i4_tirage = states.i4_garcon.duplicate(true)
	states.i4_tirage.scene = "i4_tirage"
	states.i4_tirage.vars.seconde_fraude = 1
	states.i4_regard = states.i4_tirage.duplicate(true)
	states.i4_regard.scene = "i4_regard"
	states.i4_solde_haut = states.clocher_complet.duplicate(true)
	states.i4_solde_haut.scene = "i3_solde"
	var contract: Dictionary = states.i4_solde_haut.vars
	var gardens: Dictionary = StoryLoader.get_scene("i3_jardins").choices[0]
	EffectRunner.apply_effects(gardens.effects,contract,states.i4_solde_haut.flags)
	for id in ["i3_boiserie","boiserie_lise"]:
		var departure: Dictionary = (states.i3_rentrer if id == "i3_boiserie" else states.clocher_complet).duplicate(true)
		departure.scene = "i3_boiserie"
		EffectRunner.apply_effects(gardens.effects,departure.vars,departure.flags)
		EffectRunner.apply_effects(StoryLoader.get_scene("i3_solde").choices[0].effects,departure.vars,departure.flags)
		states[id] = departure
	states.clocher_refus = states.clocher_complet.duplicate(true)
	states.clocher_refus.vars.merge({"refus_garcon":1,"chaines_vues":1},true)
	states.clocher_incomplet = states.i4_choix.duplicate(true)
	states.clocher_incomplet.vars.merge({"choix_garcon":"promesse","rencontre_garcon":1,"registre":0,"voie_registre":"","solde_abandonne":0,"fiole_ysilde":0,"fiole_refusee":0,"fiole_presentee":0,"issue_sonneur":"vaincu"},true)
	states.i4_retour = states.i4_choix.duplicate(true)
	states.i4_retour.scene = "i4_retour"
	states.retour_garcon = states.i4_choix.duplicate(true)
	states.retour_garcon.scene = "i3_jardins"
	states.retour_garcon.vars.merge({"choix_garcon":"voyage","rencontre_garcon":1},true)
	states.i3_chasseuse = states.i3_ravin.duplicate(true)
	states.i3_chasseuse.scene = "i3_chasseuse"
	states.i3_rue = states.i3_ravin.duplicate(true)
	states.i3_rue.scene = "i3_rue"
	states.i3_rue.vars.sort_ravin = "ignore"
	for key in ["medecin_manche","medecin_porte","medecin_route"]:
		var doctor: Dictionary = states.i3_cour.duplicate(true)
		doctor.scene = "i3_medecin"
		doctor.vars.anselme = {"medecin_manche":"aide","medecin_porte":"escorte","medecin_route":"passe"}[key]
		doctor.vars.medaillon = int(key!="medecin_route")
		doctor.vars.fiole_ysilde = int(key=="medecin_manche")
		doctor.vars.fiole_refusee = 1-doctor.vars.fiole_ysilde
		states[key] = doctor
	states.marrek_copie = states.i3_ordre.duplicate(true)
	states.marrek_copie.vars.merge({"ordre_detention":1,"garcon_entendu":1,"copie_signalee":1,"copie_saisie":0},true)
	for road in ["route","foret"]:
		var battle: Dictionary = states.i3_ordre.duplicate(true)
		battle.scene = "i3_garde_"+road
		battle.vars.chemin_karn = road
		battle.vars.issue_marrek = "combat"
		states[battle.scene] = battle
	states.patrouille_copie = states.i2_hommes.duplicate(true)
	states.patrouille_copie.vars.merge({"ordre_detention":1,"garcon_entendu":1,"couronnes":12},true)
	for id in ["i2_livraison","i2_garde_veyr","i2_patrouille"]:
		var visit: Dictionary = (states.i2_hommes if id=="i2_patrouille" else states.i2_grilles).duplicate(true)
		visit.scene = id
		states[id] = visit
	var search: Dictionary = states.i2_voiture.duplicate(true)
	search.vars.merge({"malle_lise":"perdue","lise_ignoree":0,"peage":"libre","fin_peage":"menace","rencontre_garcon":1,"choix_garcon":"libre","eglise_j3":1},true)
	states.sortie_surveillee = search
	var trail: Dictionary = states.i2_empreinte.duplicate(true)
	trail.scene = "i2_pistage"
	trail.vars.piste_examinee = 1
	trail.vars.repere_aubin = 1
	states.piste_aubin = trail
	var paid: Dictionary = states.i2_huile.duplicate(true)
	paid.scene = "i2_double_paie"
	paid.vars.recu_paye = 1
	paid.vars.couronnes -= 6
	states.recu_paye = paid
	var heard: Dictionary = states.i2_main.duplicate(true)
	heard.vars.eglise_j3 = 1
	heard.vars.garcon_entendu = 1
	states.depart_sans_copie = heard
	var supper: Dictionary = states.i2_abri.duplicate(true)
	supper.scene = "i2_souper"
	supper.vars.eglise_j3 = 1
	supper.vars.rencontre_garcon = 1
	supper.vars.choix_garcon = "promesse"
	supper.vars.ordre_detention = 1
	states.souper_constance = supper
	states.souper_evasion = supper.duplicate(true)
	states.souper_evasion.vars.choix_garcon = "libre"
	states.i2_pillards = states.i2_barrer.duplicate(true)
	states.i2_pillards.scene = "i2_pillards"
	for id in ["i1_peage","i1_refus_route","i1_echappee","i1_bandits","i1_forge","i1_gabarit","i1_rembourser","i1_moulin"]:
		var start_state: Dictionary = states.i1_carte.duplicate(true)
		start_state.scene = id
		states[id] = start_state
	var negotiation: Dictionary = states.i1_forge.duplicate(true)
	negotiation.scene = "i1_etabli"
	negotiation.vars.fer = "aucun"
	states.forge_marche = negotiation
	states.i1_caisse = states.carte_souper.duplicate(true)
	states.i1_caisse.scene = "i1_caisse"
	states.i1_caisse.vars.fin_peage = "dispute"
	states.forge_remise = negotiation.duplicate(true)
	states.forge_remise.scene = "i1_offre"
	states.forge_remise.vars.merge({"fer":"deux","solution_fer":"gabarit","couronnes":37,"tarif":37,"prix_fer":"fixe"},true)
	states.forge_comptant = states.forge_remise.duplicate(true)
	states.forge_comptant.scene = "i1_etabli"
	states.forge_comptant.vars.erase("tarif")
	states.forge_comptant.vars.erase("prix_fer")
	states.forge_comptant.vars.merge({"couronnes":61,"peage":"libre","fin_peage":"dispute","caisse_peage":"gardee"},true)
	states.malle_caisse = states.i2_perron.duplicate(true)
	states.malle_caisse.vars.merge({"peage":"libre","fin_peage":"dispute","caisse_peage":"gardee"},true)
	states.malle_caisse.vars.couronnes += 24
	states.potion_gue = states.i2_carte_quatre.duplicate(true)
	states.potion_gue.scene = "i2_retour_loups"
	states.potion_gue.vars.merge({"combat_loups":1,"sort_loups":"abattus","couronnes":12,"potions":0,"pv":14},true)
	var overlay := CanvasLayer.new()
	overlay.layer = 120
	add_child(overlay)
	overlay.add_child(bar)
	bar.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	bar.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	bar.add_child(selector)
	selector.get_popup().max_size = Vector2i(440,520)
	var ordered := LABELS.duplicate()
	ordered.merge(states)
	for id in ordered:
		if not states.has(id) or not StoryLoader.has_scene(states[id].scene):
			continue
		selector.add_item(LABELS.get(id,id))
		selector.set_item_metadata(selector.item_count-1,id)
	selector.item_selected.connect(_launch)
	var again := Button.new()
	again.text = "Rejouer · F3"
	again.pressed.connect(func(): _launch(selector.selected))
	bar.add_child(again)
	var hide_bar := Button.new()
	hide_bar.text = "Masquer · F2"
	hide_bar.pressed.connect(bar.hide)
	bar.add_child(hide_bar)
	var args := OS.get_cmdline_user_args()
	if "--plates" in args:
		await _check_plates()
		return
	var start := "i1_carte"
	for arg in args:
		if arg.begins_with("--scene="):
			start = arg.trim_prefix("--scene=")
	for i in selector.item_count:
		if selector.get_item_metadata(i) == start:
			selector.select(i)
			_launch(i)
			if "--verify" in args:
				_verify(start)
			return
	push_error("Point de départ inconnu " + start)
	get_tree().quit(1)

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_F2: bar.visible = not bar.visible
			KEY_F3: _launch(selector.selected)
			_: return
		get_viewport().set_input_as_handled()

func _launch(index: int) -> void:
	if game:
		remove_child(game)
		game.queue_free()
	var state: Dictionary = states[selector.get_item_metadata(index)]
	game = GAME.instantiate()
	var story = game.get_node("NarrativeController")
	story.preview_id = state.scene
	story.preview_state = state.duplicate(true)
	add_child(game)
	game._narrative.session.file_path = "user://karn_test.json"

func _check_plates() -> void:
	bar.hide()
	var errors := 0
	for id in ["i1_aldren","i2_lettres","i3_boiserie","boiserie_lise","i4_poignets","i4_tresse","i4_pierre","i4_portes","i4_marche","i4_panneau","i4_appel","i4_constance","i3_pain","i3_paves","i3_etal","i3_sept","i3_dix_huit","i2_gue","i2_clou","i2_aubin","i2_lavoir","i2_releve_poste","i2_perron","i2_chemise_bleue","i2_grilles","i2_boite","i2_doyen","i2_recette","clocher_vide","i1_lest","i1_forge","i2_matin_trois","i2_lit","i2_crue"]:
		var index := -1
		for i in selector.item_count:
			if selector.get_item_metadata(i)==id:
				index = i
				break
		if index < 0:
			push_error("Aperçu absent "+id)
			errors += 1
			continue
		_launch(index)
		await get_tree().process_frame
		await get_tree().process_frame
		var spread = game._book._layout._spread
		var plate: Rect2 = spread._plate.get_rect()
		var valid: bool = spread._plate.visible and spread.continuation.is_empty() and spread._plate.texture != null
		valid = valid and plate.size.x >= (562 if id in ["i1_aldren","i2_lettres","i3_boiserie","boiserie_lise","i4_poignets","i4_tresse","i4_pierre","i4_portes","i4_marche","i4_panneau","i4_appel","i4_constance","i1_forge","clocher_vide","i2_aubin","i2_lavoir","i2_perron","i2_chemise_bleue","i2_releve_poste","i3_pain","i3_paves","i3_sept","i3_dix_huit"] else 300)
		if spread._left.visible:
			valid = valid and plate.end.y <= spread._left.position.y and spread._left.get_content_height() <= spread._left.size.y+1
		valid = valid and spread._body.get_content_height() <= spread._body.size.y+1
		valid = valid and (spread.is_linear or spread._choices.size.y <= spread._actions.size.y+1)
		if not valid:
			errors += 1
		print(id, " ", "OK" if valid else "ÉCHEC", " image ", int(plate.size.x), " suite ", spread.continuation.length())
		if DisplayServer.get_name() != "headless":
			await RenderingServer.frame_post_draw
			var capture := get_viewport().get_texture().get_image()
			capture.resize(1200,675,Image.INTERPOLATE_LANCZOS)
			capture.save_png("res://.godot/lecture_"+id+".png")
	print("Illustrations, erreurs ",errors)
	get_tree().quit(int(errors>0))

func _verify(start: String) -> void:
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("res://.godot/test_"+start+".png")
	bar.hide()
	await get_tree().process_frame
	if DisplayServer.get_name() != "headless":
		await get_tree().create_timer(5.5 if start in ["p_duel","i4_duel","i3_chasseuse","i1_bandits","i2_pillards","i2_meute","i2_garde_veyr","i2_patrouille","i3_garde_route","i3_garde_foret"] else 1.0).timeout
		if start == "i1_bandits" and "--rules" in OS.get_cmdline_user_args():
			game._combat_panel._open_page(true)
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var capture := get_viewport().get_texture().get_image()
		capture.resize(1200,675,Image.INTERPOLATE_LANCZOS)
		var title := "regles" if start == "i1_bandits" and "--rules" in OS.get_cmdline_user_args() else start
		capture.save_png("res://.godot/lecture_"+title+".png")
	var errors := 0
	for pass_index in 2:
		var story = game._narrative
		for key in states[start].vars:
			if story.vars.get(key) != states[start].vars[key]:
				errors += 1
		if not story.session.preview or story.get_current_scene_id() != states[start].scene or story.flags != states[start].flags:
			errors += 1
		if pass_index == 0:
			story.vars.couronnes = -1
			_launch(selector.selected)
			await get_tree().process_frame
	if start in ["i1_carte","carte_apres_colin","carte_souper","i2_carte","i2_carte_quatre"]:
		var atlas = game._book._layout._atlas
		if atlas.actions.has("i1_relais") != (start not in ["carte_apres_colin","i2_carte","i2_carte_quatre"]):
			errors += 1
		if atlas.actions.has("i1_derniere") != (start == "carte_souper"):
			errors += 1
		for key in atlas.pins:
			atlas.pins[key].pressed.emit()
			await atlas.anim.finished
			if DisplayServer.get_name() != "headless":
				await RenderingServer.frame_post_draw
				get_viewport().get_texture().get_image().save_png("res://.godot/trajet_"+key+".png")
	print("Test direct ",start," erreurs ",errors)
	get_tree().quit(int(errors > 0))
