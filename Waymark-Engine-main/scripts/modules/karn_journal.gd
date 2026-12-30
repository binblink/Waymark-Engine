extends RefCounted

const PEOPLE := 0
const LEADS := 1
const BUSINESS := 2

static func revision(note: Dictionary) -> String:
	return (note.title + "\n" + note.text).sha256_text()

static func person(result: Array[Dictionary], id: String, title: String, lines: Array) -> void:
	result.append({"id":id, "section":PEOPLE, "title":title, "text":"\n".join(lines)})

static func people(result: Array[Dictionary], v: Dictionary, scene: String, left: bool) -> void:
	var supper: bool = scene in ["i1_souper","i1_tournee","i1_ysilde","i1_verre","i1_reveil_cloches","i1_palier"] or v.get("note_perrine",0)
	var market: bool = v.get("piste_couturiere",0) or scene == "i1_course"
	var summons: bool = v.get("convocation_vue",0) or scene == "i1_convocation"
	var choice := str(v.get("choix_garcon",""))
	var boy_known: bool = choice in ["libre","promesse","voyage"]
	var interview: bool = v.get("entretien_veyr",0) == 1
	var evening: bool = v.get("noms_copies",0) >= 6 or scene in [
		"i2_mur_soir","i2_dette","i2_bilan_veyr","i2_recette","i2_flacon",
		"i2_laisser_fiole","i2_parole_soir","i2_dernier_mot","i2_six_noms"]
	var orchard: bool = v.get("vers_lus",0) or scene in ["i3_vergers","i3_vers","i3_signature"]
	var lines := ["Fille de Gaspard. Partie trois jours avant mon arrivée."]
	if v.get("question_portrait",0):
		lines.append("Une petite dent de travers, en bas à gauche.")
	if v.get("signet_lu",0) or scene in ["i1_prets","i1_emprunts","i1_carte_karn","i1_signet"]:
		lines.append("Rapportait ses livres à l’église un par un.")
	if scene == "i3_chaise" or v.get("eleonore_retrouvee",0):
		lines.append("Vivante. De la poussière jusque dans les sourcils. Elle a voulu savoir combien son père me payait.")
	if orchard:
		lines.append("Laisse des fruits et de l’eau là où elle voit passer les gens.")
	if v.get("vers_lus",0):
		lines.append("Le Sonneur l’a attrapée par le poignet. On voit encore la marque des doigts.")
	if v.get("nuit_18",0) and scene != "i3_ligne":
		lines.append("Si j’oublie un nom, elle me le dira. Si c’est elle, je le lui dirai.")
	person(result,"eleonore","Éléonore Veyr",lines)

	lines = ["Père d’Éléonore. C’est lui qui paie."]
	if v.get("lettre_eleonore",0) or v.get("germain_note",0) or scene in ["i1_questions","i1_portrait","i1_ecriture","i1_prime","i1_limites","i1_karn","i1_soupcon","i1_lettre"]:
		lines.append("Le soir où elle est partie, il a dîné seul.")
	if v.get("question_prime",0):
		lines.append("Ne veut pas que le conseil apprenne sa disparition.")
		if v.get("mortemer_informe",0):
			lines.append("J’avais déjà donné son nom à Mortemer.")
	if interview:
		lines.append("Il y a vingt-sept ans, il a laissé sa femme au clocher de Karn. À sa fille, il a dit qu’elle était morte de fièvre.")
		if scene not in ["i2_tiroir","i2_gardienne"]:
			lines.append("Vingt-sept lettres pour Constance. Une à chaque anniversaire. Pas une seule cachetée.")
	if scene == "i2_peur" or v.get("peur_gaspard",0):
		lines.append("Je lui ai demandé pourquoi il n’avait pas pris sa place. Il avait peur.")
	if v.get("contrat_rempli",0):
		lines.append("A tiré une seconde chaise devant son bureau pour sa fille.")
	person(result,"gaspard","Gaspard Veyr",lines)

	if scene in ["p_cloches","p_choix"] or v.has("anselme"):
		lines = ["À genoux dans la boue. Barbe blanche, deux fioles à la ceinture."]
		var morning := v.has("temoignage_anselme") or scene in ["i1_matin","i1_voisine"]
		if morning:
			lines.append("Apothicaire. Il est rentré chez lui. Sa voisine l’a vu. Au matin, sa porte était ouverte. Aucune trace de lui.")
			match v.get("anselme",""):
				"escorte": lines.append("Je l’ai raccompagné. J’ai entendu tourner la clé.")
				"aide": lines.append("Il m’a donné un médaillon d’étain. Un oiseau, une aile presque effacée.")
				"question": lines.append("Après la deuxième cloche, il a cru qu’on l’appelait. Je n’ai entendu personne.")
				"passe": lines.append("Il a levé la main. Je ne me suis pas arrêté.")
		if v.has("fiole_presentee") or scene == "i3_medecin":
			lines.append("Aux grandes portes de Karn. Il attend un convoi de remèdes.")
			if v.get("fiole_presentee",0):
				lines.append("Il a refusé la fiole d’Ysilde tant que les portes restent fermées.")
			if v.get("medaillon_montre_karn",0):
				lines.append("Il m’a reconnu en voyant l’oiseau. Ça n’a duré qu’un instant.")
		person(result,"route","Anselme" if morning else "Le vieil homme de la route",lines)

	if scene in ["i1_berthe","i1_prix"] or v.has("ragout"):
		lines = ["Tient le Sanglier boiteux."]
		if scene == "i1_prix" or v.has("ragout"):
			lines.append("Fait payer d’avance. On lui a déjà fait le coup.")
		if supper:
			lines.append("M’a gardé une place à la table des habitués.")
		if scene in ["i2_sacoche","i2_courrier"] or v.has("sacoche_perrine"):
			lines.append("Sait où Perrine s’assoit et de quel côté elle pose sa sacoche. Plus à quoi elle ressemble.")
		person(result,"berthe","Berthe",lines)
	if scene in ["i1_feu","i1_mortemer","i1_gue"] or v.has("mortemer_informe"):
		lines = ["Doyen du conseil."]
		if scene != "i1_feu":
			lines.append("M’a donné ses gants. Ils étaient encore tièdes.")
		if scene == "i1_gue" or v.has("mortemer_informe"):
			lines.append("Fait brûler les lanternes du gué toute la nuit.")
		if v.get("mortemer_informe",0):
			lines.append("Je lui ai dit qui je cherchais.")
		if scene == "i2_manchettes" or v.get("mortemer_releve",0):
			lines.append("Je lui ai demandé pourquoi il ne prenait pas la relève. Il paraît que quelqu’un doit continuer à gouverner.")
		if scene in ["i3_ordre","i3_refus_public","i3_delai","i3_retrait","i3_arrestation"] or v.has("issue_marrek"):
			lines.append("A donné l’ordre de m’arrêter.")
		person(result,"mortemer","Théobald de Mortemer",lines)
	if scene == "i1_gue" or v.has("mortemer_informe"):
		lines = ["Une enfant. On a retrouvé une de ses chaussures au gué."]
		if scene == "i2_absents" or v.get("mur_lu",0):
			lines.append("Sept ans, d’après sa fiche chez Ysilde.")
		if scene == "i2_mathilde" or boy_known:
			lines.append("La fille du tanneur. Le jour où Aldren n’a pas voulu lire son nom, le garçon a frappé à la porte jusqu’à ce qu’il revienne.")
		person(result,"mathilde","Mathilde",lines)
	if scene == "i1_table" or v.get("germain_note",0):
		lines = ["Charpentier. Son client n’arrive plus à dater sa dernière livraison."]
		if supper:
			lines.append("Sa femme garde ses lunettes. Il ne voit rien de près sans elles. Elle a repris les coudes de sa chemise de nuit avec du tissu à carreaux bleus.")
		if scene in ["i3_empreintes","i3_cordon"] or v.has("pensee_cordon"):
			lines.append("Vivant. Les carreaux bleus aux coudes. C’était bien lui. Je lui ai parlé des lunettes. Il m’a demandé de remercier sa femme. Il ne reconnaît plus son nom.")
		if scene == "i3_vivant" or orchard:
			lines.append("Il croit que sa maison brûle. Éléonore a vidé six seaux avec lui.")
		person(result,"germain","Germain",lines)
	if scene in ["i1_perrine","i1_course"] or v.get("perrine_rencontree",0) or v.has("sacoche_perrine"):
		lines = ["Porte le courrier des fermes."]
		if supper and scene != "i1_souper":
			lines.append("A pris du pain dans la corbeille du voisin pour me le donner.")
		var mail: bool = v.get("courrier_examine",0) == 1
		if v.has("ton_perrine"):
			lines.append("Jamais ma chope sur sa sacoche. J’ai promis.")
		if mail or v.has("sacoche_perrine"):
			var bag := ""
			if v.get("sacoche_confiee",0):
				bag = "Éléonore a promis de rendre sa sacoche à Perrine."
			elif v.get("souvenir_perrine",0):
				bag = "Je lui ai rendu sa sacoche. Elle a tout de suite vu la marque de la chope."
			elif v.get("sacoche_perrine",0) and (v.get("lettre_perrine",0) or scene == "i3_reponse"):
				bag = "J’ai vu Perrine à Karn. J’ai gardé sa sacoche."
			elif v.get("sacoche_perrine",0) and not left:
				bag = "J’ai sa sacoche. La lui rendre si je la retrouve."
			elif v.has("sacoche_perrine"):
				bag = "J’ai laissé sa sacoche à Berthe."
			if mail:
				bag = "Sa tournée était prête." + (" " + bag if not bag.is_empty() else "")
			if v.get("fiche_perrine",0):
				bag += "\n\nChez Ysilde, quinzième fiche. Perrine frappait trois fois. La troisième avec le pied."
			lines.append(bag)
		if scene in ["i3_courrier","i3_reponse"] or v.get("lettre_perrine",0):
			lines.append("À Karn, elle frappe toujours de la même façon. Elle demande des médicaments aux soldats devant les portes.")
		if v.get("lettre_perrine",0):
			lines.append("Éléonore a gardé sa lettre.")
		person(result,"perrine","Perrine",lines)
	if market:
		lines = ["Cherche son fils. C’est Perrine qui m’a envoyé la voir."]
		if scene in ["i1_boutons","i1_chemise"] or summons:
			lines.append("On lui répète qu’elle finira par oublier.")
		if v.get("visites_closes",0) and (v.get("rencontre_garcon",0) or v.get("garcon_entendu",0) or v.get("ordre_detention",0) or v.get("copie_saisie",0)):
			lines.append("Je lui ai fait signe que non. Je mentais.")
		if choice == "libre" and (scene == "i2_marches_quatre" or v.get("revu_mere",0)):
			lines.append("Son fils le lui a dit. Elle a redressé le col de ma chemise.")
		person(result,"couturiere","La couturière",lines)
	if summons:
		lines = ["Dix-neuf ans. Disparu depuis près de deux semaines. Chemise bleue, un bouton en moins au col, un autre au poignet gauche."]
		if not boy_known:
			var lead := "Interroger frère Aldren sur la charge honorifique."
			if v.get("entretien_aldren",0) or scene in ["i1_garcon","i1_vaisselle"]:
				lead = "Aldren me renvoie au conseil pour la charge honorifique."
			lines.append("\n" + lead + " La mère garde la convocation.")
		if v.get("date_convocation",0):
			lines.append(("" if boy_known else "\n") + "Rendez-vous le jour de la première sonnerie.")
		if v.get("garcon_entendu",0):
			lines.append("Il est vivant. Je l’ai entendu derrière la porte. Mortemer a signé l’ordre de l’enfermer.")
		if boy_known:
			lines.append("Il devait remplacer Constance au clocher de Karn. Éléonore l’a averti.")
			match choice:
				"libre":
					lines.append("Il a retrouvé sa mère. Elle le cache chez une voisine et continue à réclamer des recherches." if v.get("revu_mere",0) else "Il est sorti. Il retrouvera sa mère ce soir.")
				"promesse":
					lines.append("Je lui ai promis de chercher un autre moyen de faire taire les cloches.")
				"voyage":
					if v.get("meche_vue",0) and scene not in ["i4_meche","i4_berceuse","i4_voix","i4_attente","i4_garcon","i4_tirage"]:
						lines.append("Il est monté au clocher. Il veut que je le regarde dans les yeux avant de lui demander quoi que ce soit.")
					else:
						lines.append("Il ira à Karn avec Aldren. Il s’est réservé le droit de refuser.")
		if v.get("refus_garcon",0):
			lines.append("Je n’ai pas voulu lui promettre de dire à sa mère que c’était moi. Il a dit non.")
		person(result,"fils","Le fils de la couturière",lines)
	if market:
		lines = ["Travaille le cuir, au marché."]
		if scene == "i1_couture" or v.get("botte_recousue",0):
			lines.append("A recousu ma botte. Si elle lâche, il me la reprend, même en pleine nuit.")
		if str(v.get("secours_gue","")) == "botte":
			lines.append("Dans la rivière, il a regardé la couture de ma botte. « Je vous avais dit que ça tiendrait. »")
		if v.get("rapport_gue",0):
			lines.append("Perdu à la lisière. Pieds nus, avec des souliers d’enfant.")
		if scene == "i2_seize" or v.get("fiche_aubin",0):
			lines.append("Il faisait essayer les deux chaussures, même quand on ne lui en apportait qu’une. Pour ne pas faire de jalouse.")
		person(result,"aubin","Aubin",lines)
	if scene in ["i1_lise","i1_epi"] or v.has("tampon_lise"):
		lines = ["Boulangère."]
		if scene == "i1_epi" or v.get("tampon_lise",0):
			lines.append("Sur son pain, un grain manque au milieu de l’épi. Son tampon est ébréché. Sa sœur l’a taillé à douze ans.")
		match v.get("malle_lise"):
			"intacte": lines.append("Je lui ai rapporté sa malle. Même la bourse y était.")
			"bourse": lines.append("Elle a récupéré son tampon et sa malle. Les voleurs ont emporté la bourse.")
			"perdue": lines.append("Deux hommes sont repartis avec sa malle.")
		if v.get("lise_partie",0) and v.get("malle_lise") in ["intacte","bourse","perdue"]:
			lines.append("Elle est partie chez sa sœur.")
		person(result,"lise","Lise",lines)
	if v.has("cuivre_decrit") or v.get("exercice_colin",0) or scene in ["i1_colin","i1_exercice","i1_survivant","i1_essai","i1_parade","i1_ouverture","i1_chute","i1_fin_exercice"]:
		lines = ["Garde. Porte au poignet une tresse de laine jaune. C’est sa fille qui l’a faite."]
		if v.get("exercice_colin",0) and not v.get("exercice_apres_grille",0):
			lines.append("Apprend aux recrues à tomber.")
		if v.get("colin_paye",0):
			lines.append("Cinq couronnes pour m’ouvrir la grille.")
		if v.get("acces_tobin") == "menace":
			lines.append("Je l’ai menacé pour passer.")
		if v.get("exercice_apres_grille",0):
			lines.append("Apprend aux recrues à tomber.")
		if v.get("rapport_gue",0):
			lines.append("A noté mon nom dans son rapport." if v.get("aide_colin",0) else "A sorti Aubin de l’eau tout seul. Il s’est blessé à la main.")
		if v.get("colin_rempart",0) or scene == "i3_releve":
			lines.append("Retrouvé sur le rempart de Karn. Toujours sa tresse au poignet. Il attend la relève.")
			if v.get("message_colin",0):
				var via_gaspard: bool = v.get("contrat_rempli",0) and not v.get("fin_karn","") and v.get("issue_marrek") != "refus"
				lines.append("J’ai laissé un mot pour Marrek à Gaspard." if via_gaspard else "J’ai prévenu Marrek.")
			else:
				lines.append("Prévenir Marrek.")
		person(result,"colin","Colin",lines)
	if summons:
		lines = ["Prêtre de Brumeval."]
		if scene == "i1_vaisselle" or v.get("entretien_aldren",0):
			lines.append("Je lui ai parlé du garçon. Il est parti ranger la vaisselle.")
		if not v.get("aldren_absent",0) and (scene in ["i2_seuil_cellule","i2_retrait_cellule"] or v.get("rencontre_garcon",0) or v.get("garcon_entendu",0)):
			lines.append("Il garde l’ordre écrit de Mortemer. Il veut pouvoir le montrer à la mère.")
		if scene == "i2_mathilde" or boy_known:
			lines.append("Tous les matins, il lit au garçon les noms des disparus. Pour le faire changer d’avis.")
		if choice in ["promesse","voyage"] and scene not in ["i2_promesse_garcon","i2_voyage_garcon"]:
			lines.append("Je lui ai demandé pourquoi il ne prenait pas la place du garçon. Son devoir, c’est d’assurer la transmission. Le sacrifice, c’est pour les autres.")
		person(result,"aldren","Frère Aldren",lines)
	if scene in ["i1_consigne","i1_sarcasme","i1_passage","i1_pression"] or v.has("acces_tobin"):
		lines = ["Fossoyeur."]
		if v.get("corde_tobin",0):
			lines.append("Descend les cercueils avec une corde de cloche. Le vendeur lui a juré qu’elle était unique. Ils sont sept à l’avoir achetée.")
		if scene in ["i2_lavoir","i2_grille_lavoir","i2_roue","i2_chute","i2_trappe","i2_panier","i2_frein","i2_vanne","i2_berge","i2_renfort"] or v.get("lavoir_fini",0):
			lines.append("Au lavoir, il a tenu la tête de la lavandière hors de l’eau avec sa corde.")
		person(result,"tobin","Tobin",lines)
	if scene in ["i1_marrek","i1_cordon","i1_silence_marrek"] or v.get("vu_grille",0):
		lines = ["Commande les gardes. A deviné que j’avais servi."]
		if v.get("confidence_marrek",0):
			lines.append("Je lui ai parlé du cordon de quarantaine. Il m’a demandé ce qu’ils étaient devenus. J’aimerais bien le savoir.")
		if scene == "i3_feuille" or v.get("appel_colin",0):
			lines.append("A servi deux bols de soupe et retiré les oignons du second. Il ne savait plus à quoi ressemblait Colin.")
		if v.get("passage_ecuries",0):
			lines.append("A soulevé le loquet de la cour avant de sortir. J’ai filé par les écuries.")
		else:
			match v.get("issue_marrek"):
				"refus": lines.append("A refusé devant témoins l’ordre de m’arrêter.")
				"delai": lines.append("M’a laissé une demi-heure. Le temps de lire ses ordres.")
				"retrait": lines.append("A envoyé ses hommes fouiller les granges. Il m’a laissé prendre le chemin de Karn.")
				"combat":
					if scene not in ["i3_garde_route","i3_garde_foret","i3_ecuries"]:
						lines.append("On s’est battus. Après, personne ne m’a suivi.")
		person(result,"marrek","Le capitaine Marrek",lines)
	if scene == "i1_dates" or v.get("dates_tobin",0) or v.get("meche_vue",0):
		lines = ["« Épouse aimée et mère dévouée. » La femme de Gaspard ?"]
		var family: bool = boy_known or scene in ["i2_releve_karn","i2_mathilde"] or (interview and scene != "i2_tiroir")
		if family or evening:
			lines.append(("La mère d’Éléonore. " if family else "") + "Vivante, au clocher de Karn. Depuis vingt-sept ans, elle garde les morts dans sa tête.")
		if scene in ["i4_constance","i4_meche","i4_berceuse"] or v.get("meche_vue",0):
			lines.append("Le même grain de beauté que sa fille, sous l’œil gauche. Elle a l’air un peu plus jeune qu’elle.")
		if v.get("meche_vue",0):
			lines.append("Vingt-sept ans qu’elle garde une mèche des cheveux de sa fille dans son col.")
		person(result,"constance","Constance Veyr",lines)
	if supper and scene not in ["i1_souper","i1_tournee"]:
		lines = ["Herboriste. La seule cabane, après le gué."]
		if v.get("question_courrier",0) != 1:
			lines.append("A recousu la main du père de Perrine sur la table de la cuisine.")
		if v.get("mur_lu",0):
			lines.append("Une fiche au mur pour chaque disparu. Elle demande à ceux qui les cherchent de lui parler d’eux.")
		if evening or (interview and scene not in ["i2_tiroir","i2_gardienne","i2_lettres","i2_boite","i2_recherches","i2_peur"]):
			lines.append("À dix-neuf ans, on l’avait tirée au sort pour le clocher. Constance a fait recommencer le tirage. C’est son propre nom qui est sorti.")
		if scene == "i2_dette" or v.get("ysilde_peur",0):
			lines.append("Quarante-six ans aujourd’hui. Elle a toujours peur.")
		if scene == "i3_chemins" or v.has("chemin_karn"):
			lines.append("A gardé sa chaise à Éléonore.")
		person(result,"ysilde","Ysilde",lines)

# Read the same milestones as the story. Current-page checks cover the interval
# between reading a fact and recording the corresponding choice in the save.
static func entries(v: Dictionary, scene: String) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	if not v.has("contrat_relu"):
		return result
	var letter: bool = v.get("lettre_eleonore",0) == 1 or scene == "i1_lettre"
	var job := "Ramener Éléonore Veyr à son père, Gaspard, à Brumeval.\n\nCinquante couronnes reçues. Cent cinquante à son retour."
	if v.get("solde_abandonne",0):
		job = "Retrouver Éléonore Veyr. J’ai gardé les cinquante couronnes d’avance et renoncé aux cent cinquante autres en échange du registre."
	var signet: bool = v.get("signet_lu",0) == 1 or scene == "i1_signet"
	if signet:
		job += "\n\nJ’ai comparé le mot que m’a donné Gaspard au signet du traité. Même écriture."
	elif letter:
		job += "\n\nJ’ai un mot d’Éléonore. Comparer son écriture avec ce qu’elle a laissé dans les livres de l’église."
	var left: bool = v.get("contrat_abandonne",0) == 1
	if left:
		job = "J’ai quitté Brumeval. Je garde l’avance. Les cent cinquante autres couronnes resteront chez Gaspard."
	elif v.get("contrat_rempli",0):
		job = "Éléonore est rentrée chez son père de son plein gré. " + ("Le registre valait les cent cinquante couronnes." if v.get("solde_abandonne",0) else "Gaspard m’a payé le solde.")
	elif v.has("promesse_ysilde"):
		job += "\n" + ("J’ai promis à Ysilde de demander son avis à Éléonore." if v.promesse_ysilde else "Je parlerai à Éléonore. Je n’ai rien promis à Ysilde.")
	result.append({"title":"Le contrat", "text":job})
	if v.get("barre_des_t",0) or v.get("soupcon_karn",0):
		var details := PackedStringArray()
		if v.get("barre_des_t",0):
			details.append("Éléonore barre les deux t d’un seul trait qui revient en crochet sur la gauche.")
		if v.get("soupcon_karn",0):
			details.append("Éléonore a demandé à son père combien de temps il fallait pour aller à Karn à pied.")
			if v.get("carte_karn_vue",0):
				details.append("Aldren m’a montré la carte. Il lui a donné du papier. L’a-t-elle recopiée ?")
			else:
				details.append("Elle a trouvé une carte dans un livre de l’église.")
		result.append({"title":"Les pistes de Gaspard", "text":"\n\n".join(details)})
	if scene == "i1_berthe" or scene == "i1_prix" or v.has("ragout"):
		var names := "À mon arrivée, Berthe comptait déjà quatorze nuits de sonneries. Les gens disparaissent."
		result.append({"title":"Le Sanglier boiteux", "text":names})
	if v.has("signalement") or scene in ["i1_marches","i1_couturiere","i1_boutons"]:
		result.append({"title":"La charrette du sud", "text":"La roue réparée au cuivre. À deux jours de marche de Brumeval, la femme a entendu les cloches. Son mari, rien.\n\nElle est partie pieds nus. Elle lui a dit de laisser ses souliers, qu’elle en avait d’autres à la maison. Il les a gardés."})
	if v.get("rapprochement_parents",0):
		result.append({"title":"Deux parents", "text":"Gaspard se souvient qu’Éléonore lui a demandé s’il rentrait dîner. La couturière sait encore où manquaient les boutons de son fils.\n\nPourquoi les voisins sont-ils si sûrs qu’elle va l’oublier ?"})
	if v.get("dates_tobin",0) or scene == "i1_dates":
		var graves := "Trois cercueils sans dépouille. Funérailles il y a 81, 54 et 27 ans. Sur la dernière tombe, le nom de Constance Veyr. Tobin a porté son cercueil."
		if v.get("cycle_releve",0):
			graves += "\n\nVingt-sept ans entre chaque enterrement."
		if v.get("lest_connu",0):
			graves += "\n\nD’après Tobin, les trois cercueils contenaient des pierres. Qu’est devenue Constance ?"
		result.append({"title":"Le cimetière", "text":graves})
	if v.get("cloche_date",0) or scene == "i1_question_cloche":
		var bell := "La cloche de Brumeval a été descendue il y a 27 ans. D’où venaient les sonneries sur la route ?"
		if scene in ["i1_cloche","i1_constance_aldren","i1_prets","i1_emprunts","i1_carte_karn"] or v.get("entretien_aldren",0) or signet:
			bell += "\n\nUne cathédrale dans les ruines de Karn, d’après Aldren."
		if v.get("ordre_cloche",0):
			bell += "\n\nAldren a donné l’ordre lui-même."
		if v.get("lien_cloche",0) or scene == "i1_annee":
			bell += "\n\nLa même année que les funérailles de Constance Veyr."
		result.append({"title":"Le clocher vide", "text":bell})
	if signet:
		result.append({"title":"Le signet d’Éléonore", "text":"Traité sur les morts, rendu à l’église avant son départ. Sur le signet, de sa main :\n\n« Père a dépensé une fortune pour retrouver un homme capable de parler aux morts. Il aurait peut-être dû commencer par écouter les vivants. »"})
	if v.get("peage") is String:
		var report := {"libre":"La route est libre. On a rapporté la charrette à son propriétaire.","patures":"Les familles ont pris le chemin des pâtures. Les hommes du péage sont toujours là.","couple":"Huit couronnes pour faire passer le couple. La file n’a pas bougé.","defaite":"J’ai repris connaissance dans le fossé. La femme aux chaises m’a rendu ce carnet.","bloque":"Le couple est rentré au Sanglier. La route est toujours barrée."}
		if v.get("caisse_peage") == "gardee":
			report.libre += " J’ai gardé les vingt-quatre couronnes."
		elif v.get("caisse_peage") == "rendue":
			report.libre += " J’ai rendu huit couronnes à chacune des trois familles."
		result.append({"title":"Le péage", "text":report[v.peage]})
	if v.has("fer"):
		var order := {"deux":"Les deux commandes seront prêtes.","gonds":"Les gonds seront prêts. Le muletier a repris son argent.","fers":"L’homme aux gonds a repris son argent. Les mules auront leurs fers.","mensonge":"Cinq couronnes pour faire porter le chapeau à l’apprentie. J’ai pris l’argent.","aucun":"J’ai laissé le maître régler ses comptes."}
		result.append({"title":"La forge","text":order[v.fer]})
	if v.get("moulin_visite",0):
		var rings := "La meunière cherche le propriétaire d’une alliance trouvée dans la farine. Elle a servi deux tasses. Je ne suis pas resté.\n\nLa marche du seuil est usée à gauche."
		if v.get("initiales_moulin",0):
			rings += "\n\nMargot. M et H sur la grande alliance, H et M sur la petite."
		match v.get("sort_alliances",""):
			"acte":
				rings = "Hugues et Margot ont signé ensemble l’emprunt du moulin. Je lui ai montré l’acte."
				if v.get("nom_cloue",0) or scene == "i2_clou":
					rings += "\n\nElle m’a demandé d’écrire le nom de son mari en grosses lettres. Elle a cloué le papier au-dessus de son lit."
			"lettres":
				rings = "Hugues était son mari. Je lui ai laissé les lettres. Elle en a ouvert une."
			"silence":
				rings = "La grande alliance était à Hugues. Je ne lui ai rien dit."
		result.append({"title":"Le moulin","text":rings})
	if scene in ["i1_reveil_cloches","i1_palier"] or v.get("note_perrine",0):
		result.append({"title":"De ma propre main", "text":"Demain, dormir chez Ysilde.\n\nLes cloches n’y prennent pas les souvenirs.\n\nC’est Perrine qui me l’a dit."})
	if v.get("refuge_connu",0):
		result.append({"title":"Au-delà du gué", "text":"Chez Ysilde, les souvenirs restent. Même là, on peut encore être appelé." if left else "Dormir chez Ysilde pour garder ce qu’il me reste de mes souvenirs. Même ici, on peut encore être appelé."})
	if v.get("mur_lu",0):
		result.append({"title":"Le mur des noms", "text":"Hugues, meunier. Boitait à gauche. Mathilde aimait les pommes rouges. Germain devait réparer le toit.\n\nAucune fiche pour Éléonore ni pour le fils de la couturière."})
	if scene == "i2_trois" or v.get("lettre_trois_lue",0):
		var note := "Éléonore est venue chez Ysilde. Elle lui a laissé une lettre."
		if v.get("lettre_trois_lue",0):
			note += "\n\nÉléonore pensait avoir sauvé le fils de la couturière. Pourquoi le conseil a-t-il dit à sa mère que les cloches l’avaient pris ?"
			if not left and not v.get("eglise_j3",0) and not v.get("visites_closes",0):
				note += "\n\nRetourner voir Aldren."
		result.append({"title":"Trois personnes", "text":note})
	if v.get("bottes_vues",0) and not v.get("avis_loups",0):
		result.append({"title":"Chez Aubin", "text":"Trois bottes mordues au talon sur le sentier des bergers. Regarder demain si l’avis de prime est sur la porte."})
	if v.get("echo_lavoir",0):
		result.append({"title":"Au lavoir", "text":"« Ouvrez… pitié… »\n\nLa roue était arrêtée. La lavandière était déjà dehors."})
	if v.get("copie_saisie",0):
		result.append({"title":"La page arrachée","text":"Les hommes du doyen ont emporté ma copie de l’ordre. Il me reste ma parole."})
	elif v.get("ordre_detention",0):
		result.append({"title":"Copié sous l’église","text":"Garder le garçon sous clé. Porter son nom au relevé des disparus.\n\nThéobald de Mortemer"})
	if v.get("jour_quatre",0):
		result.append({"title":"Les Veyr","text":"Les papiers de Gaspard sur Karn sont dans sa bibliothèque. Qu’est-ce qu’Éléonore a trouvé là-bas ?"})
	if v.get("avis_loups",0):
		var trail := "Aubin a cloué l’avis avant de partir. Douze couronnes pour deux loups."
		if v.get("piste_examinee",0):
			trail = "À gauche une botte, à droite un pied nu. Les loups ont suivi ce marcheur. Aubin avait déjà les deux pieds nus."
		if v.get("repere_aubin",0):
			trail += "\n\nDeux pieds nus au col. Aubin ? J’ai coincé une branche entre deux pierres. Reprendre vers le nord."
		var wolves := {"ronde":"Les bergers montent la garde au col.","ecartes":"Les sonnailles ont fait fuir les bêtes.","abattus":"Deux loups abattus. Douze couronnes.","abandon":"Les moutons sont rentrés tôt.","fuite":"J’ai dû courir. Les loups tiennent encore le sentier.","defaite":"Le berger m’a ramené. Le sentier reste dangereux."}
		if v.has("sort_loups"):
			trail += "\n\n"+wolves[v.sort_loups]
		elif v.get("preparatifs_finis",0):
			trail += " Je n’ai pas pris la prime."
		result.append({"title":"Le sentier des bergers","text":trail})
	if v.get("sort_recu",0) is String and v.sort_recu != "refus":
		var oil := {"garde":"Le sergent a repris l’argent.","familles":"Les familles ont eu leur huile.","silence":"Quatre couronnes pour me taire."}
		result.append({"title":"Le bon 47","text":"Mortemer a bien payé pour éclairer le gué. C’est le marchand qui a encaissé deux fois.\n\n"+oil[v.sort_recu]})
	if v.get("souvenir_constance",0):
		var air := "Il fallait deux refrains pour endormir Éléonore. Constance s’en souvient."
		if v.get("boite_confiee",0):
			air += " Je leur ai laissé la boîte."
		result.append({"title":"La boîte à musique","text":air})
	elif v.get("boite_confiee",0):
		result.append({"title":"La boîte à musique","text":"J’ai confié la boîte à Éléonore pour qu’elle en joue à sa mère."})
	elif v.get("boite_musique",0):
		result.append({"title":"La boîte à musique","text":"Gaspard m’a confié la boîte de Constance. La lui faire écouter si je la retrouve."})
	if v.get("seconde_fraude",0):
		result.append({"title":"Le second tirage","text":"J’ai lu les instructions de Théobald. Sur chaque billet, le même nom. Constance Veyr. Gaspard a gardé le brouillon."})
	var register_known := bool(v.get("registre",0) or v.get("registre_remis",0))
	if register_known:
		var source := "J’ai volé le registre aux Veyr." if v.get("voie_registre")=="vol" else "Gaspard m’a remis le registre."
		if v.get("entretien_veyr",0) or v.get("fiole_ysilde",0) or v.get("fiole_refusee",0) or scene in ["i2_bilan_veyr","i2_recette","i2_flacon","i2_laisser_fiole"]:
			source += " Mille huit cent quarante-deux noms. En face, les familles qui ont profité de leur disparition."
		if v.get("registre_remis",0):
			source += " Je l’ai laissé à Éléonore au manoir."
		result.append({"title":"Biens confisqués","text":source})
	elif v.has("patrouille"):
		result.append({"title":"Les archives","text":"Les comptes de Karn sont restés au manoir."})
	if v.has("patrouille"):
		var lead := "Ils ont de l’avance." if v.get("avance_mortemer",0) else "J’ai réussi à les retarder."
		result.append({"title":"Les hommes du doyen","text":"Mortemer veut qu’on lui livre Éléonore. Deux de ses hommes sont en route pour Karn. "+lead})
	if v.get("fiole_ysilde",0) or v.get("fiole_refusee",0) or v.get("fiole_remise",0):
		var flask := "J’en emporte une fiole." if v.get("fiole_ysilde",0) else "J’ai laissé la fiole chez Ysilde."
		if v.get("fiole_remise",0):
			flask = "J’ai laissé la fiole à Éléonore avec le registre."
		result.append({"title":"Le remède","text":"On se soigne encore à Brumeval avec la recette volée aux malades de Karn. "+flask})
	if v.get("destination_confirmee",0):
		result.append({"title":"Le dernier mot d’Éléonore","text":"Ysilde me l’a confirmé. Éléonore est partie à Karn dans l’espoir de ramener les appelés."})
	if v.get("appel_colin",0):
		var ravine := v.has("issue_marrek") and scene not in ["i3_garde_route","i3_garde_foret","i3_passage_force","i3_treve","i3_ecuries"]
		result.append({"title":"Dix-septième appel","text":"Hugues, Mathilde, Germain, Anselme, Perrine, Aubin. Et maintenant Colin."+("\n\nSans oignons." if ravine else "")})
	elif v.get("noms_copies",0)==6:
		result.append({"title":"Du onzième au seizième appel","text":"Hugues, Mathilde, Germain, Anselme, Perrine, Aubin.\n\nRetrouver Éléonore à Karn."})
	if scene in ["i3_ordonnance","i3_empreintes","i3_cordon"] or v.has("pensee_cordon"):
		var decree := "« Aucun habitant de Karn ne sera abandonné. » Trois jours pour livrer les remèdes. Le premier nom sous la promesse, c’est Veyr."
		if scene != "i3_ordonnance" and register_known:
			decree += "\n\nLes Veyr ont hérité de toute la rue."
		result.append({"title":"L’ordonnance de Karn","text":decree})
	if v.get("pommes_visite",0):
		var stall := "Une petite fille avec une seule chaussure vend des cailloux rouges. Elle dit que ce sont des pommes."
		if v.get("etal_couvert",0):
			stall += "\n\nOn a couvert l’étal ensemble. Elle a gardé la plus belle dans sa main."
		result.append({"title":"Les pommes rouges","text":stall})
	if v.get("eleonore_retrouvee",0) or scene == "i3_chaise":
		var reunion := "J’ai retrouvé Éléonore sous la cathédrale. Elle en avait compté cinq. J’ai sept noms dans mon carnet."
		if v.get("vers_lus",0) or scene == "i3_signature":
			reunion += "\n\nRendre leurs noms aux morts de Karn. Ouvrir les portes. Apporter le remède."
		result.append({"title":"Sept noms","text":reunion})
	if v.get("nuit_18",0):
		result.append({"title":"Dix-huitième appel","text":"J’ai laissé une ligne après Colin.\n\n18. ____________________"})
	match v.get("issue_sonneur",""):
		"apaise":
			result.append({"title":"Le Sonneur","text":"Il attendait qu’on lui réponde. Trois cents ans. Il m’a laissé reprendre la fiole."})
		"vaincu":
			result.append({"title":"Le Sonneur","text":"« Pourquoi personne n’est venu ? » Je l’entends encore."})
	for note in result:
		note.id = note.title
		note.section = BUSINESS if note.title in ["Le contrat","Le péage","La forge"] else LEADS
	people(result,v,scene,left)
	return result
