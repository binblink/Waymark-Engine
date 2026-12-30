# Les promesses du chasseur et les six fins

[Découpage](14-Decoupage.md#montage-des-six-fins) · [Épilogues](05-Chapitres.md) · [Règles](06-Jeu.md) · [Jour 5 jouable](../Waymark-Engine-main/story/scenes/jour_cinq.json) · [Jour 6 jouable](../Waymark-Engine-main/story/scenes/jour_six.json) · [Fins du clocher](../Waymark-Engine-main/story/scenes/fins.json)

Pour écrire une fin, suivre sa colonne, puis relire la ligne du garçon et les essais correspondants. Une conséquence peut tenir en un geste. Les rappels déjà joués n’ont pas tous besoin d’une seconde scène.

## Où en est le jeu ?

| Fin | État | Dernière décision |
|---|---|---|
| Cinquante couronnes | Jouable | Quitter Brumeval au matin du jour 3. La partie s’arrête avant l’enquête sous l’église. |
| Le mercenaire | Jouable aux catacombes au jour 5, au seuil et au sommet au jour 6. | Éléonore accepte de rentrer. Confirmer le départ avant de quitter Karn. |
| Le gardien du pacte | Jouable | Le fils de la couturière accepte lui-même la garde pour vingt-sept ans. |
| Le dernier sonneur | Jouable | Le chasseur se porte volontaire, même s’il a de quoi libérer les morts. |
| Le Silence de Brumeval | Jouable | Après la vision, confirmer qu’on brise les chaînes. Les toucher laisse le choix. |
| Le poids de la vérité | Jouable | Confirmer la lecture avec le registre et la fiole. À la première réponse des morts, la relève devient impossible. |

Les cinq dernières fins débloquent le profil libre en partie normale. Une mort au duel, un aperçu et le départ du jour 3 ne le débloquent pas.

## Les départs avant la résolution

**Cinquante couronnes.** L’avance est déjà versée. Aucune nouvelle rentrée d’argent. Remettre à Berthe la lettre d’Éléonore pour Gaspard et la sacoche si elle a été prise. Retirer les objets sans créditer une restitution à Perrine. Quelques mois plus tard, la couturière écrit sur les relevés. Le chasseur ignore le sort de son fils et celui d’Éléonore.

**Le mercenaire.** Conserver la décision avant le paiement. Le retour au choix rétablit l’inventaire et l’argent du chasseur. Au jour 6, la reprise retrouve le seuil ou le sommet, y compris après rechargement de l’épilogue.

| Point à vérifier | Jour 5, catacombes | Jour 6, avant le duel | Jour 6, après le Sonneur |
|---|---|---|---|
| Pourquoi rentrer ? | Livre au manoir, remède chez Ysilde ou renfort face au Sonneur, selon ce qui manque. | Même obstacle. Tenir compte de la nuit passée ensemble. | Le passage est libre. Éléonore regarde sa mère. Avec les deux objets, les hommes de Mortemer menacent le passage après la première réponse. |
| Perrine | Aucune entrevue à Karn. Si le chasseur a la sacoche, Éléonore se charge de la rendre. | La lettre est chez Éléonore. Conserver le choix de restitution. | Même règle. Aucune scène de retour au Sanglier. |
| Lise | « Dix-huit » dans le ravin après confirmation. Aucune identité révélée. | Sonnerie déjà entendue dans les ruines. Quelques jours plus tard, Berthe apporte la lettre de la sœur à Éléonore au manoir. | Même règle. Ne pas rejouer le ravin à la tombée du jour ni compter un dix-neuvième appel. |
| Garçon en voyage | Le lendemain, le Sonneur empêche le passage. Aldren le ramène sous l’église. | Même obstacle si le Sonneur est encore là. | Le garçon n’a pas été sollicité ou a refusé la relève. Éléonore lui propose de venir. Il retourne en cellule avec Aldren pour éviter une visite des gardes chez sa mère. |
| Constance | Pas de rencontre. | Pas de rencontre. | Elle a pu entendre la berceuse. Aucun transfert, aucun rétablissement. |

Au manoir, confier à Éléonore les objets rapportés. La boîte pour Constance et la sacoche pour Perrine quittent le sac sans activer de souvenir. Gaspard reconnaît le livre volé. Verser 150 couronnes une seule fois sauf si `solde_abandonne = 1`. Marrek ignore le retour d’Éléonore en arrivant. Il apprend où est Colin de vive voix en cas de refus public, sinon par un mot confié à Gaspard. Dans le premier cas, il remet son ordre à Éléonore avant de rendre son insigne. Sortie discrète par les jardins. Les traits sur la boiserie continuent.

## Le fils de la couturière

[Ses choix](Personnages/Successeur.md) · [Conséquences au village](05-Chapitres.md#ce-quil-reste-des-ordres)

| Sous l’église | Le mercenaire | Le gardien du pacte | Le dernier sonneur | Le Silence | La vérité |
|---|---|---|---|---|---|
| Jamais rencontré | Détention maintenue. Sans indice, le chasseur l’ignore. | Inaccessible. | Aldren le libère et avoue. Éléonore le raconte au chasseur. | En cellule, il frappe pour faire passer les remèdes. | Aldren le ramène à sa mère avant le jugement. |
| `promesse` | Il demande si le chasseur est rentré. Sa soupe refroidit. | Inaccessible. | Avant le transfert, confier à Éléonore le message pour lui. Après sa libération, elle le transmet puis rapporte sa réponse au clocher. | Même cellule. La promesse reste sans réponse. | Libération et échange à la sortie de l’église avant le départ. |
| `libre` | Sa mère lui apporte ses repas chez la voisine. | Inaccessible. | Sa mère et lui apprennent ensemble qui a pris la garde. | Substitution dans sa cachette. | Sa mère le retrouve chez la voisine. Ils traversent la place deux fois devant les gardes. |
| `voyage` | Voir les trois moments du départ ci-dessus. | Lui expliquer les options, le laisser seul avec Constance, attendre son accord explicite. Sa mère corrige le registre du village. | Il redescend avec Aldren et retrouve sa mère. | Substitution là où il se trouve. | Il redescend avec les autres. Chez sa mère, il ouvre la porte à Aldren et l’invite à entrer. |

La variable est `choix_garcon`. Sans rencontre, `garcon_entendu = 1` permet au chasseur de parler à Éléonore de la voix et de l’ordre, même après la saisie de la copie. Il ignore ce que le garçon aurait répondu. Dans la vérité, tous les chemins conduisent au départ de la mère et du fils trois jours après la fin du pacte.

**Au clocher.** Lors de son premier voyage, le garçon a refusé au pied de l’escalier. Il ne voit Constance que s’il revient au jour 6. Proposer la demande uniquement en cas de voyage. Le chasseur peut encore renoncer avant de poser la question. Après l’entretien avec Constance, le garçon accepte à voix haute si le chasseur s’engage à dire lui-même à sa mère où il est et qui lui a demandé ce sacrifice. Sans cet engagement, il refuse. `refus_garcon` ferme cette seule demande, y compris après une sauvegarde. Sa réaction s’affiche même si le chasseur a déjà examiné l’argent. Aucun jet pour lui faire changer d’avis. Ni les paroles de Constance ni la présence d’Aldren ne valent accord.

## Qui retrouve qui ?

Les deux relèves arrêtent les appels pendant vingt-sept ans. Les morts restent liés au gardien. La vérité les libère. Dans ces trois fins, les appelés rentrent par leurs propres moyens ou avec de l’aide. L’oubli des proches ne disparaît pas d’un coup.

| Promesse ou geste | Le gardien du pacte | Le dernier sonneur | Le Silence | La vérité |
|---|---|---|---|---|
| Perrine et Berthe | Bière si la sacoche a été rendue, tabouret sinon. | Mêmes variantes, sans le chasseur à l’auberge. | Aucun retour. | Après le parvis, mêmes variantes. Berthe ne la reconnaît pas. |
| Lettre de Perrine | Les portes restent closes. Aucun soldat ne la reçoit. | Même règle. | Aucune remise après la rupture. | Après le remède, Éléonore remet la feuille à un soldat sur le parvis. Seule la quatrième correction date du matin. |
| Souvenir du cordon | La barre reste en place. | Pas d’ouverture. | Pas de treuil. | Au treuil, une phrase selon la pensée choisie, même si le chasseur s’est tu devant Marrek. |
| L’homme à la charrette et sa femme | Au Sanglier, il sort de sa besace les souliers qu’elle lui avait dit de laisser. Elle lui tend un pied. | Même scène, sans le chasseur. | Aucun retour. | Même scène, même si la charrette est restée dans le fossé. |
| Mathilde et le tanneur | Berthe lui trouve des chaussons. Son père vient la chercher. La pierre reste dans sa paume seulement si le joueur a aidé à couvrir l’étal. | Mêmes retrouvailles. | Aucun retour. | Mêmes retrouvailles après Perrine. |
| Tobin et la tombe de Constance | Pas de visite au jardin. | Pas de visite au jardin. | Aucun retour. | Tobin apporte la pierre de la fausse tombe au jardin. Constance lit son nom et lui demande de la laisser contre le mur, avec ou sans berceuse. |
| Anselme | Reconnaissance selon le médaillon montré. | Adapter le point de vue, le chasseur reste au clocher. | Aucune reconnaissance au retour. | Le médecin reçoit le remède après l’ouverture. Il reconnaît ou non le chasseur. |
| Constance | Elle respire. Graves séquelles, soins et visites de Gaspard. Deuxième refrain si elle a entendu la boîte. | Même sort. Le carnet reste sur la dernière marche. Éléonore lit le nom du chasseur en haut de la première page, au-dessus de la mission. | Incluse dans la substitution. | Au jardin, séquelles et davantage d’autonomie. La berceuse préserve aussi des souvenirs familiaux. |
| Colin et Marrek | Le chasseur fait prévenir Marrek au gué. | Éléonore fait prévenir Marrek au nom du chasseur. | Pas de retrouvailles. | Son frère le reconnaît sur le parvis. Seul un refus public fait témoigner Marrek. |
| Lise | Elle s’arrête en chemin. Lettre de sa sœur avant la dernière image. | Éléonore lit la lettre à sa visite suivante. | Montrer la cuisine avant la rupture. Aucun courrier après. | Lettre avant le choix de vie du chasseur. |
| Aldren et Mortemer | La couturière reprend la plume au doyen. | Aldren rend le garçon à sa mère s’il y a lieu. | Le doyen réclame l’ouverture des portes. Finir sur le panneau KARN. | Juger Aldren ou le laisser réparer. L’audience de Mortemer a lieu dans les deux cas. |

Dans les deux relèves, Éléonore dépose le registre sur le bureau si le chasseur l’avait obtenu. Dans la vérité, elle ne le présente à son père qu’au moment des comptes. C’est là que Gaspard réagit au vol éventuel. À l’audience, Gaspard atteste la provenance du registre même volé, produit le brouillon du tirage et accepte de restituer les biens. Distinguer les témoins du parvis, l’ordre d’arrestation de Marrek et l’ordre de détention du garçon. Les hommes de la patrouille ignorent le secret du tirage. Après les épilogues, proposer sans jet la route, la reconstruction de Karn ou la vie à Brumeval.

### Quatre images pour le retour des appelés

[Retours jouables](../Ecriture-Karn/04-La-derniere-sonnerie/08-Les-retours.md) dans les deux relèves et la vérité. Seule la vérification de la couture de la botte exige la présence du chasseur. Dans « Cinquante couronnes », « Le mercenaire » et le Silence, ne montrer aucune de ces retrouvailles.

| Qui | Ce que le joueur a fait | Au retour |
|---|---|---|
| Germain | Il a transmis le message de sa femme à Karn et noté « Vivant ». C’est elle qui a gardé le paquet. | Sa femme défait le nœud. Germain remet ses lunettes et examine les carreaux bleus cousus sur son coude. |
| Hugues | Margot portait déjà les deux alliances. Selon `sort_alliances`, elle a vu l’acte, reçu les lettres ou n’a rien appris du chasseur. | Hugues tend la main. Si `nom_cloue` est actif, Margot compare le nom au-dessus du lit à celui qu’il vient de donner. Avec les lettres, elle lui montre l’enveloppe ouverte. Sinon, elle essaie la grande alliance à son doigt. Garder une seule variante. |
| Aubin | Au gué, le chasseur a aidé Colin ou l’a laissé agir seul. La réparation de la botte au marché est indépendante. | Aubin revient pieds nus, les souliers d’enfant à la main. Si le chasseur est présent et que `botte_recousue` vaut 1, Aubin se baisse pour vérifier sa couture. |
| La fille de Colin | Le chasseur a chargé Marrek de lui dire qu’il allait chercher son père. Le fil s’effilochait déjà à la brèche. | Au poste, elle défait ce qui reste de la tresse jaune et la refait au poignet de son père. Dans la vérité, son oncle a d’abord reconnu Colin au parvis. |

## Ce que la sauvegarde doit distinguer

| Dans le jeu actuel | Décision attendue pour la suite |
|---|---|
| `sacoche_perrine` indique la possession. | En III.09, seule la remise à Perrine retire le sac et active `souvenir_perrine`. Croiser avec `courrier_examine` pour les Roux. Garder le sac ou l’avoir laissé chez Berthe mène au tabouret. Éléonore garde la lettre dans tous les cas. |
| `lettre_perrine` | Éléonore garde la demande de médicaments même si la sacoche est restée à l’auberge. Dans Le mercenaire, aucune remise aux soldats. Au jour 5, ils sont repartis avant de rencontrer Perrine. Au jour 6, les portes restent fermées. |
| `pensee_cordon` | À [l’ouverture des portes](05-Chapitres.md#le-poids-de-la-vérité--les-grandes-portes), `mains` rappelle la lance, `maladie` le doute, `enfant` l’âge qu’il aurait aujourd’hui. Ne pas décider de son sort. |
| `nuit_18` et `palier` | La nuit à Karn ne donne aucun nom à inscrire après Colin. Au réveil, le palier 3 validé rend une fois la moitié du nouveau maximum de PV. Le départ depuis les catacombes saute ces étapes. |
| `pommes_visite` donne la vraie pomme dans le récit d’Éléonore. | Seul `etal_couvert` donne la pierre au retour. |
| `medaillon` permet de le montrer. | Lire `medaillon_montre_karn` pour la reconnaissance. `fiole_presentee` concerne le refus d’Anselme et ne consomme rien. |
| `entretien_veyr = 1` indique que le chasseur a lu la dernière ligne du journal et entendu Gaspard confirmer la remise de la mèche. Éléonore le sait dans tous les parcours. | [IV.03 en jeu](Personnages/Constance.md#la-mèche) · À la première rencontre avec Constance, Éléonore cherche la mèche. Sans entretien au manoir, elle précise à qui étaient les cheveux. Aucun rappel si le joueur repart avant cette rencontre. Le carnet note `meche_vue`. La berceuse reste indépendante. |
| `boite_musique` permet de jouer la berceuse. | Seule l’écoute devant Constance active `souvenir_constance`. Au manoir, Éléonore parle alors du second refrain à Gaspard. |
| `issue_sonneur` vaut `apaise` ou `vaincu` après la montée. | L’argument d’Éléonore change. Le remède et les conditions du rite restent identiques. Avant le duel, la variable est absente. |
| `chaines_vues` | La vision avertit du danger et restitue le choix. L’argent reste intact. |
| `registre`, `voie_registre`, `solde_abandonne`, `fiole_ysilde`, `fiole_refusee` | Distinguer le remède laissé chez Ysilde de la recette jamais découverte. L’apaisement du Sonneur rend la fiole. Le frottis explique la consigne sans ajouter un objet obligatoire. |
| `issue_marrek` peut valoir `refus`, `delai`, `retrait`, `arrestation` ou `combat`. | Seul `refus` donne l’ordre original à l’audience. Le passage par les écuries a déjà eu sa conséquence au ravin. |
| L’invitation d’Ysilde est transmise en III.08 dans tous les parcours. | Dans Le mercenaire, Éléonore retrouve sa chaise chez Ysilde le lendemain et récupère la fiole seulement si `fiole_refusee = 1`. |
| `promesse_ysilde` et le choix de la lecture des sept noms | La question à Éléonore est déjà posée. Ne jamais confondre cette parole avec la promesse au garçon. |
| `contrat_rempli`, `registre_remis`, `fiole_remise`, `boite_confiee`, `sacoche_confiee`, `message_colin` | Traces du retour au manoir. Revenir au choix doit aussi annuler le dépôt, le paiement et le message. |

## Raccords jouables

Dans les quatre fins, le dernier passage par le choix du clocher sert de point de reprise. Sauvegarder au cours de l’épilogue conserve ce point.

1. **Marrek dans les deux relèves.** Confier la nouvelle à Éléonore si le chasseur reste au clocher. Si le chasseur redescend, lui laisser la transmettre. Réserver la reconnaissance par le frère au parvis de la vérité.
2. **Anselme dans Le dernier sonneur.** Le faire parler du chasseur à Éléonore. Elle pourra lui rapporter ses mots. Le texte en face à face ne fonctionne que s’ils se trouvent ensemble.
3. **Le contrat hors du Mercenaire.** Dans Le gardien du pacte et Le poids de la vérité, le chasseur raccompagne Éléonore et reçoit 150 couronnes sauf renonciation. Dans Le dernier sonneur, il reste au clocher. Aucun paiement dans cette fin ni dans le Silence.

## Parcours de contrôle

- Prendre la sacoche puis partir au jour 3, rentrer au jour 5, ou rester et refuser de la rendre. Vérifier les trois inventaires et l’absence de bière au retour.
- Rendre la sacoche, visiter l’étal sans le couvrir, garder le médaillon en poche et ouvrir la boîte. Attendre la bière et le refrain seuls. Inverser les quatre gestes sur un second parcours.
- Faire venir le garçon, le laisser refuser, examiner les chaînes puis retirer la main. Sauvegarder et reprendre. Le retour et le volontariat restent ouverts. La vérité dépend encore des deux objets.
- Sans registre, passer le Sonneur par le duel. Avec les deux objets, tester le duel puis l’apaisement sur deux parties. Vérifier que la fiole est disponible jusqu’au médecin et que la lecture interdit une relève tardive.
- Rejouer le retour du jour 6 avant et après le Sonneur. Contrôler le sort du garçon, la sonnerie unique, la sacoche et le solde.
- Croiser refus public ou délai de Marrek avec les deux décisions sur Aldren. Quatre audiences, deux avec l’original de Marrek. Le brouillon de Gaspard est toujours produit.
- Dans la vérité, jouer les trois pensées du cordon. Vérifier la réplique au treuil et la remise de la lettre de Perrine même sans sacoche. La lettre de la sœur de Lise arrive séparément.
- Briser les chaînes avec le garçon en cellule, libre puis au clocher. Vérifier le lieu de chacun, les absents, la perte du nom du chasseur et le panneau final.
