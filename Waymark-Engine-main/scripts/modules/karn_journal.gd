extends RefCounted

# Read the same milestones as the story. Current-page checks cover the interval
# between reading a fact and recording the corresponding choice in the save.
static func entries(v: Dictionary, scene: String) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	if not v.has("contrat_relu"):
		return result
	var letter: bool = v.get("lettre_eleonore",0) == 1 or scene == "i1_lettre"
	var morning: bool = v.has("temoignage_anselme") or scene in ["i1_matin","i1_voisine"]
	var market: bool = v.has("piste_couturiere") or scene == "i1_course"
	var summons: bool = v.get("convocation_vue",0) == 1 or scene == "i1_convocation"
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
		if v.has("mortemer_informe") or scene == "i1_gue":
			names += "\n\nMathilde. On a retrouvé une de ses chaussures au gué."
		if v.get("germain_note",0) or scene == "i1_table":
			names += "\n\nGermain, charpentier. Son client n’arrive plus à dater sa dernière livraison."
		result.append({"title":"Le Sanglier boiteux", "text":names})
	if morning:
		var witness := "L’apothicaire que j’ai croisé sur la route est rentré chez lui. Sa voisine l’a vu. Au matin, sa porte était ouverte. Aucune trace de lui."
		match v.get("anselme",""):
			"escorte": witness += "\n\nJe l’ai raccompagné. J’ai entendu tourner la clé."
			"aide": witness += "\n\nIl m’a donné un médaillon d’étain. Un oiseau, une aile presque effacée."
			"question": witness += "\n\nAprès la deuxième cloche, il a cru qu’on l’appelait. Je n’ai entendu personne."
			"passe": witness += "\n\nIl a levé la main. Je ne me suis pas arrêté."
		result.append({"title":"Anselme", "text":witness})
	if market:
		var errands := PackedStringArray(["Perrine, la messagère des fermes, m’a envoyé voir la couturière qui cherche son fils."])
		if v.get("botte_recousue",0) or scene == "i1_couture":
			errands.append("Aubin a recousu ma botte. Si elle lâche, il me la reprend, même en pleine nuit.")
		if v.get("tampon_lise",0) or scene == "i1_epi":
			errands.append("Sur le pain de Lise, un grain manque au milieu de l’épi. Son tampon est ébréché.")
		result.append({"title":"La place du marché", "text":"\n\n".join(errands)})
	if v.has("signalement") or scene in ["i1_marches","i1_couturiere","i1_boutons"]:
		result.append({"title":"La charrette du sud", "text":"La roue réparée au cuivre. À deux jours de marche de Brumeval, la femme a entendu les cloches. Son mari, rien.\n\nElle est partie pieds nus. Elle lui a dit de laisser ses souliers, qu’elle en avait d’autres à la maison. Il les a gardés."})
	if summons:
		var son := "Dix-neuf ans. Disparu depuis près de deux semaines. Chemise bleue, un bouton en moins au col, un autre au poignet gauche.\n\n"
		if v.get("entretien_aldren",0) or scene in ["i1_garcon","i1_vaisselle"]:
			son += "Aldren me renvoie au conseil pour la charge honorifique."
		else:
			son += "Interroger frère Aldren sur la charge honorifique."
		son += " La mère garde la convocation."
		if v.get("date_convocation",0):
			son += "\n\nRendez-vous le jour de la première sonnerie."
		result.append({"title":"Le fils de la couturière", "text":son})
	if v.get("rapprochement_parents",0):
		result.append({"title":"Deux parents", "text":"Gaspard se souvient qu’Éléonore lui a demandé s’il rentrait dîner. La couturière sait encore où manquaient les boutons de son fils.\n\nPourquoi les voisins sont-ils si sûrs qu’elle va l’oublier ?"})
	if v.get("dates_tobin",0) or scene == "i1_dates":
		var graves := "Trois cercueils sans dépouille. Funérailles il y a 81, 54 et 27 ans. Sur la dernière tombe, le nom d’Isolde Veyr. Tobin a porté son cercueil."
		if v.get("cycle_releve",0):
			graves += "\n\nVingt-sept ans entre chaque enterrement."
		if v.get("lest_connu",0):
			graves += "\n\nD’après Tobin, les trois cercueils contenaient des pierres. Qu’est devenue Isolde ?"
		result.append({"title":"Le cimetière", "text":graves})
	if v.get("confidence_marrek",0):
		result.append({"title":"Le capitaine Marrek", "text":"Je lui ai parlé du cordon de quarantaine. Il m’a demandé ce qu’ils étaient devenus. J’aimerais bien le savoir."})
	if v.get("cloche_date",0) or scene == "i1_question_cloche":
		var bell := "La cloche de Brumeval a été descendue il y a 27 ans. D’où venaient les sonneries sur la route ?"
		if scene == "i1_cloche" or v.get("entretien_aldren",0) or signet:
			bell += "\n\nUne cathédrale dans les ruines de Karn, d’après Aldren."
		if v.get("ordre_cloche",0):
			bell += "\n\nAldren a donné l’ordre lui-même."
		if v.get("lien_cloche",0) or scene == "i1_annee":
			bell += "\n\nLa même année que les funérailles d’Isolde Veyr."
		result.append({"title":"Le clocher vide", "text":bell})
	if signet:
		result.append({"title":"Le signet d’Éléonore", "text":"Traité sur les morts, rendu à l’église avant son départ. Sur le signet, de sa main :\n\n« Père a dépensé une fortune pour retrouver un homme capable de parler aux morts. Il aurait peut-être dû commencer par écouter les vivants. »"})
	if v.has("peage"):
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
	if v.has("sacoche_perrine"):
		var bag := "J’ai sa sacoche. La lui rendre si je la retrouve." if v.sacoche_perrine and not left else "J’ai laissé sa sacoche à Berthe."
		if v.get("sacoche_confiee",0):
			bag = "Éléonore a promis de rendre sa sacoche à Perrine."
		elif v.get("souvenir_perrine",0):
			bag = "Je lui ai rendu sa sacoche. Elle a tout de suite vu la marque de la chope."
		elif v.sacoche_perrine and (v.get("lettre_perrine",0) or scene == "i3_reponse"):
			bag = "J’ai vu Perrine à Karn. J’ai gardé sa sacoche."
		if v.get("courrier_examine",0):
			bag += " Sa tournée était prête."
		if v.get("fiche_perrine",0):
			bag += "\n\nChez Ysilde, quinzième fiche. Perrine frappait trois fois. La troisième avec le pied."
		result.append({"title":"Perrine", "text":bag})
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
	if v.get("malle_lise","") is String and v.get("malle_lise","") in ["intacte","bourse","perdue"]:
		var malle := {"intacte":"J’ai rapporté sa malle à Lise. Même la bourse y était.","bourse":"Lise a récupéré son tampon et sa malle. Les voleurs ont emporté la bourse.","perdue":"Deux hommes sont repartis avec la malle de Lise."}
		result.append({"title":"Chez Lise","text":malle[v.malle_lise]+("\n\nElle est partie chez sa sœur." if v.get("lise_partie",0) else "")})
	if v.get("garcon_entendu",0):
		result.append({"title":"Sous l’église","text":"Le fils de la couturière est vivant. Je l’ai entendu derrière la porte. Mortemer a signé l’ordre de l’enfermer."})
	if v.get("copie_saisie",0):
		result.append({"title":"La page arrachée","text":"Les hommes du doyen ont emporté ma copie de l’ordre. Il me reste ma parole."})
	elif v.get("ordre_detention",0):
		result.append({"title":"Copié sous l’église","text":"Garder le garçon sous clé. Porter son nom au relevé des disparus.\n\nThéobald de Mortemer"})
	if v.get("choix_garcon","") is String and not str(v.get("choix_garcon","")).is_empty():
		var boy := {"libre":"Il est sorti. Il retrouvera sa mère ce soir.","promesse":"Je lui ai promis de chercher un autre moyen de faire taire les cloches.","voyage":"Il ira à Karn avec Aldren. Il s’est réservé le droit de refuser."}
		if v.choix_garcon == "libre" and v.get("revu_mere",0):
			boy.libre = "Il a retrouvé sa mère. Elle le cache chez une voisine et continue à réclamer des recherches."
		result.append({"title":"Le refus","text":"Le fils de la couturière devait remplacer Isolde au clocher de Karn. Éléonore l’a averti.\n\n"+boy[v.choix_garcon]})
	if v.get("rapport_gue",0):
		var report := "Colin a noté mon nom dans son rapport." if v.get("aide_colin",0) else "Colin l’a tiré de l’eau seul. Il s’est blessé à la main."
		result.append({"title":"Au gué","text":"On a perdu Aubin à la lisière. Pieds nus, avec des souliers d’enfant.\n\n"+report})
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
	if v.get("souvenir_isolde",0):
		var air := "Il fallait deux refrains pour endormir Éléonore. Isolde s’en souvient."
		if v.get("boite_confiee",0):
			air += " Je leur ai laissé la boîte."
		result.append({"title":"La boîte à musique","text":air})
	elif v.get("boite_confiee",0):
		result.append({"title":"La boîte à musique","text":"J’ai confié la boîte à Éléonore pour qu’elle en joue à sa mère."})
	elif v.get("boite_musique",0):
		result.append({"title":"La boîte à musique","text":"Gaspard m’a confié la boîte d’Isolde. La lui faire écouter si je la retrouve."})
	if v.get("seconde_fraude",0):
		result.append({"title":"Le second tirage","text":"J’ai lu les instructions de Théobald. Sur chaque billet, le même nom. Isolde Veyr. Gaspard a gardé le brouillon."})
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
		result.append({"title":"Dix-septième appel","text":"Hugues, Mathilde, Germain, Anselme, Perrine, Aubin. Et maintenant Colin.\n\nSa fille lui a fait une tresse de laine jaune. Il la porte au poignet."+("\n\nSans oignons." if v.has("issue_marrek") else "")})
	elif v.get("noms_copies",0)==6:
		result.append({"title":"Du onzième au seizième appel","text":"Hugues, Mathilde, Germain, Anselme, Perrine, Aubin.\n\nRetrouver Éléonore à Karn."})
	if scene in ["i3_ordonnance","i3_empreintes","i3_cordon"] or v.has("pensee_cordon"):
		var decree := "« Aucun habitant de Karn ne sera abandonné. » Trois jours pour livrer les remèdes. Le premier nom sous la promesse, c’est Veyr."
		if scene != "i3_ordonnance" and register_known:
			decree += "\n\nLes Veyr ont hérité de toute la rue."
		result.append({"title":"L’ordonnance de Karn","text":decree})
		if scene != "i3_ordonnance":
			result.append({"title":"Germain, charpentier","text":"Vivant.\n\nLes carreaux bleus aux coudes. C’était bien lui. Je lui ai parlé des lunettes. Il m’a demandé de remercier sa femme.\n\nIl ne reconnaît plus son nom."})
	if v.has("fiole_presentee") or scene == "i3_medecin":
		var doctor := "Anselme est aux grandes portes. Il attend un convoi de remèdes."
		if v.get("fiole_presentee",0):
			doctor += "\n\nIl a refusé la fiole d’Ysilde tant que les portes restent fermées."
		if v.get("medaillon_montre_karn",0):
			doctor += "\n\nIl m’a reconnu en voyant l’oiseau. Ça n’a duré qu’un instant."
		result.append({"title":"Le médecin de Karn","text":doctor})
	if v.get("colin_rempart",0) or scene == "i3_releve":
		var news := "Prévenir Marrek."
		if v.get("message_colin",0):
			news = "J’ai prévenu Marrek." if v.get("issue_marrek") == "refus" else "J’ai laissé un mot pour Marrek à Gaspard."
		result.append({"title":"Sur le rempart","text":"J’ai retrouvé Colin. Il porte toujours la tresse de sa fille. Il attend la relève. "+news})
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
	if v.get("lettre_perrine",0):
		result.append({"title":"Le courrier de Karn","text":"Perrine demande des médicaments aux soldats devant les portes. Éléonore a gardé sa lettre."})
	if v.get("nuit_18",0):
		result.append({"title":"Dix-huitième appel","text":"J’ai laissé une ligne après Colin.\n\n18. ____________________"})
	match v.get("issue_sonneur",""):
		"apaise":
			result.append({"title":"Le Sonneur","text":"Il attendait qu’on lui réponde. Trois cents ans. Il m’a laissé reprendre la fiole."})
		"vaincu":
			result.append({"title":"Le Sonneur","text":"« Pourquoi personne n’est venu ? » Je l’entends encore."})
	if v.get("meche_vue",0):
		result.append({"title":"Isolde Veyr","text":"Vingt-sept ans qu’elle garde une mèche des cheveux de sa fille dans son col."})
	return result
