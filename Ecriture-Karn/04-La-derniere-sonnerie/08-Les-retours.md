# La dernière sonnerie · Les retours

[Scènes jouables](../../Waymark-Engine-main/story/scenes/fins.json) · [Découpage](../../Les-Cloches-de-Karn/14-Decoupage.md#iv--la-dernière-sonnerie) · [Promesses et fins](../../Les-Cloches-de-Karn/15-Promesses-et-fins.md)

## Le poste

*fin_karn = verite*

En bas de la côte, le frère de Colin s’arrête. Il s’est mis en tête de le porter jusqu’au village. C’est Colin qui lui a demandé une pause.

Vous envoyez un garde prévenir Marrek.

*fin_karn = gardien*

Au gué, vous demandez à un garde de courir au poste.

« Dites au capitaine Marrek que j’ai retrouvé Colin. Et qu’on a besoin de bras. »

*fin_karn = sonneur*

Au gué, Éléonore arrête un garde.

« Dites à Marrek que {nom} a retrouvé Colin sur le rempart. Il est avec nous. »

Marrek arrive avec deux hommes et une civière.

« La petite, dit Colin. Elle est où ? »

« Au poste. Elle a pas voulu rentrer. »

*issue_marrek ≠ refus*

Un des gardes reconnaît Éléonore.

« Capitaine, l’ordre du doyen… »

« Il attendra. Prenez la civière par ce bout-là. On va porter madame Veyr chez elle. »

*issue_marrek = refus*

Marrek étend son manteau sur la civière pour qu’on y couche Constance.

« Il en faut combien d’autres ? »

Il regarde le sentier.

« Allez chercher la charrette. »

→ La tresse jaune

## La tresse jaune

Au poste, la petite défait ce qui reste de la tresse jaune. Il faut trois essais pour la renouer au poignet de son père. Il a la main qui tremble.

- Traverser la place. → Les lunettes · *message_colin = 1*

## Les lunettes

Sur la place, une femme défait le nœud d’un petit paquet. Elle vérifie que les lunettes sont bien dedans. Cette fois, elle ne refait pas le nœud.

« Tiens, Germain. »

Le charpentier remet ses lunettes. Il plie le bras pour examiner les carreaux bleus cousus sur son coude.

« C’était ton bon tablier. »

Sa femme lui saute au cou. Il a tout juste le temps de retirer ses lunettes.

Aubin fait le tour de la place pieds nus, une paire de souliers d’enfant à la main.

Il pousse du pied la porte de son atelier. L’avis de prime y est toujours cloué.

Il retire le clou, demande un bout de charbon à un gamin et écrit au dos de l’avis qu’il cherche à qui rendre les souliers.

*botte_recousue = 1 et fin_karn ≠ sonneur*

En vous voyant passer, il se baisse pour vérifier la couture de votre botte.

Au moulin, Margot laisse entrer un homme qui dit s’appeler Hugues. Il lui tend la main.

*nom_cloue = 1*

Elle lui demande de répéter son nom. Puis elle le lit à voix haute sur la feuille clouée au-dessus du lit.

*nom_cloue ≠ 1 et sort_alliances = lettres*

Elle va chercher l’enveloppe ouverte.

« C’est vous qui m’avez écrit tout ça ? »

« Vous avez tout gardé ? »

*nom_cloue ≠ 1 et sort_alliances ≠ lettres*

Elle détache les deux alliances qu’elle porte au cou. Elle essaie la plus grande au doigt d’Hugues.

Elle va juste bien.

→ Le tabouret

## Le tabouret

Au Sanglier boiteux, Berthe regarde entrer Perrine.

« Vous voulez une chambre ? »

*souvenir_perrine = 1*

Perrine pose la sacoche sur la table.

« Non. Une bière suffira. »

Au moment de poser la chope, Berthe s’arrête.

« Pardon. J’allais vous la mettre sur votre sacoche. »

Perrine sourit.

« Vous commencez à prendre de bonnes habitudes. »

*souvenir_perrine ≠ 1*

Perrine cherche un visage familier autour de la table. Personne ne lui fait signe. Elle hésite.

Berthe tire un tabouret.

« Asseyez-vous donc. On trouvera bien de quoi vous faire une place. »

*sacoche_perrine = 1*

Vous rapportez sa sacoche à Perrine.

*sacoche_confiee = 1*

Un peu plus tard, Éléonore envoie quelqu’un lui rapporter sa sacoche.

Près du feu, l’homme à la charrette sort de sa besace deux petits souliers usés.

Sa femme tend un pied.

« Je t’avais dit de les laisser. »

Le soir, le tanneur vient chercher sa fille. Berthe a mis à Mathilde des chaussons bien trop grands pour elle et les a bourrés de laine.

*etal_couvert = 1*

Mathilde garde au creux de sa paume la pierre qu’elle réservait.

- Au manoir des Veyr. → Les mains · *sacoche_confiee = 1 si sacoche_perrine = 1, sacoche_perrine = 0*

## Les mains

À la grille du manoir, Gaspard voit arriver la civière. Il vient en courant.

« Éléonore ! »

« Je suis là, papa. De l’autre côté. »

Il s’arrête.

Constance a passé une main entre les brancards. Elle a pris la sienne.

« Vous voulez bien me montrer où je dors ? »

Il l’accompagne jusqu’à sa chambre sans lui lâcher la main.

*fiole_ysilde = 1 ou fiole_remise = 1*

Ysilde, venue pour Constance, récupère sa fiole intacte.

*registre = 1 ou (fin_karn = sonneur et registre_remis = 1)*

Éléonore remet le grand livre sur le bureau de son père.

*fin_karn = gardien*

Éléonore consigne par écrit l’engagement du garçon. Vous signez avec elle. Elle garde le papier.

*boite_musique = 1 ou boite_confiee = 1*

Éléonore pose la boîte à musique sur la table de chevet.

*fin_karn ≠ sonneur et solde_abandonne ≠ 1*

Quand Gaspard redescend, il vous compte cent cinquante couronnes. Puis il recommence.

« Il y en a une de trop, dites-vous. »

« Merci. Ça ne m’était jamais arrivé. »

*fin_karn ≠ sonneur et solde_abandonne = 1*

Devant le tiroir de sa caisse, Gaspard hésite.

« Vous m’avez déjà payé avec le registre, dites-vous. Une parole est une parole. »

*fin_karn = sonneur*

« Et le chasseur ? » demande Gaspard en redescendant.

Sa fille lui explique pourquoi elle a fait le voyage sans vous. Puis elle lui demande du papier pour écrire ce qu’elle a vu.

- Tenir la promesse faite au garçon. → [Les deux boutons](09-La-derniere-marche.md#les-deux-boutons) · *fin_karn = gardien · Solde de 150 couronnes sauf renonciation. Le chasseur rend les objets rapportés.*
- Au village, le soir même. → [La porte ouverte](09-La-derniere-marche.md#la-porte-ouverte) · *fin_karn = sonneur*
- Retrouver frère Aldren. → [La boutique](10-Le-poids-de-la-verite.md#la-boutique) · *fin_karn = verite · Solde de 150 couronnes sauf renonciation. Le chasseur rend les objets rapportés.*
