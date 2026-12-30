# La dernière sonnerie · Le poids de la vérité

[Scènes jouables](../../Waymark-Engine-main/story/scenes/fins.json) · [Découpage](../../Les-Cloches-de-Karn/14-Decoupage.md#iv--la-dernière-sonnerie) · [Promesses et fins](../../Les-Cloches-de-Karn/15-Promesses-et-fins.md)

## La boutique

*sauf si choix_garcon = voyage ou choix_garcon = libre*

Le soir du retour, vous trouvez les portes de l’église grandes ouvertes. Aldren en sort avec le fils de la couturière. Dans la main du prêtre, la clé de la cellule.

*sauf si choix_garcon = voyage ou choix_garcon = libre et choix_garcon ≠ promesse et garcon_entendu = 1*

Vous reconnaissez la voix que vous aviez entendue sous la nef.

« Vous avez fini par l’ouvrir, cette porte », dites-vous au prêtre.

*sauf si choix_garcon = voyage ou choix_garcon = libre et choix_garcon ≠ promesse et garcon_entendu ≠ 1*

« Vous l’aviez enfermé là ? »

« Ici, sous l’église, dit Aldren. Depuis le premier soir. »

*choix_garcon = promesse*

Le garçon s’arrête devant vous.

« Vous aviez promis de chercher. »

« C’est ce que j’ai fait. »

« Quand j’ai entendu la clé, j’ai cru qu’il venait encore me lire un nom. Cette fois, il a appelé le mien. »

*sauf si choix_garcon = voyage ou choix_garcon = libre*

Aldren le raccompagne jusque chez sa mère. Elle les laisse entrer tous les deux.

*choix_garcon = voyage*

Le soir du retour, Aldren va trouver la couturière chez elle. C’est le garçon qui ouvre la porte.

« Vous pouvez entrer, frère Aldren. Je sais que vous n’aimez pas laisser un repas refroidir. »

Il laisse la porte ouverte derrière lui.

*choix_garcon = libre*

Ce soir-là, la couturière va chercher son fils chez la voisine. Ils traversent toute la place, bras dessus, bras dessous, devant les gardes. Arrivés de l’autre côté, ils font demi-tour et recommencent.

Trois jours plus tard, la couturière ferme boutique. Elle emporte ses tissus, ses aiguilles et son fils.

Elle n’oublie rien.

- Aller à l’église. → Deux chaises · *garcon_rentre = 1*

## Deux chaises

Le prêtre vous attend dans la nef. Il a tiré deux chaises près de l’entrée.

« Vous attendez quelqu’un d’autre ? »

« Non. Seulement, si vous restez debout, je vais rester debout aussi. Et j’ai mal aux genoux. »

Vous vous asseyez.

« Qu’est-ce que vous allez dire aux familles ? » demande Aldren.

« Ce que vous avez fait. »

« Et quand elles voudront savoir ce qu’il faut faire de moi ? »

Vous tirez un peu votre chaise pour le regarder en face.

« Vous avez une préférence ? »

« J’ai passé ma vie à demander aux autres de se sacrifier pour le bien du village. »

Il baisse les yeux.

« Je suppose qu’il serait particulièrement malvenu de réclamer votre indulgence aujourd’hui. »

- Demander qu’Aldren soit jugé. → Les comptes · *sort_aldren = proces*
- Lui confier la mémoire des morts. → Les comptes · *sort_aldren = memoire*

## Les comptes

*sort_aldren = proces*

« Je demanderai qu’on vous juge, frère Aldren. »

« Merci de me l’avoir dit. »

Il vous laisse ranger les chaises.

*sort_aldren = memoire*

« Vous avez lu assez de noms à ce garçon. J’en ai mille huit cent quarante-deux pour vous. Et cette fois, vous allez nous dire qui c’était. Devant tout le monde. »

Le soir, au manoir, Éléonore pose le registre des biens confisqués devant son père.

*voie_registre = vol*

Il vous regarde.

« J’aurais fini par m’apercevoir qu’il manquait. »

Entre deux pages, elle a glissé la liste de ce que la famille possède encore.

« Il y a une erreur, dit Gaspard. Ce champ-là, je l’ai vendu. »

« Regarde la colonne d’à côté. »

Il trouve le prix de vente, à la couronne près.

« J’ai fait le compte de ce qui nous vient de Karn, dit Éléonore. J’aimerais qu’on le leur rende. »

Gaspard lit le chiffre en bas de la feuille. Pour une fois, il ne vérifie pas l’addition.

« Tu sais ce que ça va nous coûter, Éléonore ? »

« Oui, papa. »

Elle referme le livre.

« À peu près ce que nous leur devons. »

→ Le brouillon

## Le brouillon

Le lendemain, c’est Gaspard qui attend sa fille devant les portes de l’église. Il a le registre sous le bras et un papier jauni à la main.

« C’est l’ordre que Mortemer a donné à son secrétaire. Pour le tirage de ta mère. »

Éléonore lit le brouillon. Une ligne suffit.

« Ils vont te demander depuis quand tu le sais. »

« Vingt-sept ans. »

« Tu pourrais perdre le reste de ta fortune. »

« J’ai déjà perdu ma femme pendant vingt-sept ans. »

« Et ta réputation ? »

Il replie le papier.

« Ma fille sait ce que j’ai fait. »

Il pousse la porte.

Il entre le premier.

→ Tous les billets

## Tous les billets

Devant les familles, Gaspard explique d’où vient le livre. Puis il lit l’ordre de Mortemer.

Le même nom sur chaque billet. Celui de Constance.

Une femme se lève.

« Et le jour où on a tiré mon père ? »

Personne ne sait lui répondre. Une autre main se lève.

Le conseil est suspendu. À l’enquête, les hommes du parvis racontent ce qu’ils ont vu et ce qu’on leur avait ordonné de faire si Éléonore sortait de Karn.

*issue_marrek = refus*

Le capitaine Marrek dépose à son tour. Il a gardé l’original de votre ordre d’arrestation.

*ordre_detention = 1*

Vous remettez au greffier la copie de l’ordre qui a fait enfermer le garçon.

*copie_saisie = 1*

Vous récitez l’ordre de détention que vous aviez copié. Puis vous expliquez au greffier à qui il doit réclamer la page arrachée à votre carnet.

À l’audience, on apporte une urne au doyen. Le greffier le prie de montrer comment se déroulait le tirage.

Pour la première fois de sa vie, Théobald demande qu’on ouvre tous les billets.

→ La clé et la lettre

## La clé et la lettre

*sort_aldren = proces*

Le jour de son procès, Aldren raconte combien de fois il est descendu sous l’église avec un repas et le nom d’un disparu.

Quand on lui demande qui détenait la clé de la cellule, il lève la main.

« Moi. »

*sort_aldren = memoire*

Chaque matin, Aldren ouvre les portes de l’église et lit à voix haute les noms des habitants de Karn. Il consacrera le reste de sa vie à retrouver, pour chacun d’eux, quelque chose à raconter après le nom.

Parmi les lettres que Berthe dépose au manoir, il y en a une de la sœur de Lise.

On venait de se mettre à table. Elle s’est levée pour mettre le pain au four. Je lui ai dit qu’on n’avait même pas fait de pâte. Elle m’a répondu que les gens sur le rempart n’avaient rien mangé depuis deux jours. Puis elle est sortie. Ses souliers sont restés sous la chaise.

Je vous écris son nom de peur que vous ne l’ayez oublié. Lise.

Sur la route du sud, Lise s’était arrêtée à l’instant où Anselme avait refermé la main sur la fiole. Il lui a fallu deux jours pour rentrer chez sa sœur.

→ Au jardin

## Au jardin

Un matin, Ysilde va chercher Constance dans sa chambre. Le lit est vide.

On la retrouve au jardin, assise à côté du puits. Elle s’est habillée toute seule. Il lui reste deux boutons à fermer dans le dos.

« Je voulais voir ce qui avait poussé. »

En quelques semaines, Constance a retrouvé ses cinquante-quatre ans. Il y a des jours où elle a encore besoin qu’on l’aide à manger. Mais elle retrouve seule le jardin.

Constance montre à Ysilde les petites marques sur le mur du couloir.

« C’est vous qui les avez faites ? »

« Oui, et dites à la fille qui passe avec son seau de ne plus me les laver. »

Tobin est venu avec une brouette. Contre le mur du jardin, il a déposé une pierre.

→ La pierre de Tobin

## La pierre de Tobin

Constance Veyr, épouse aimée et mère dévouée.

« Je savais pas trop quoi en faire », dit-il.

Constance relit son nom.

« Laissez-la là. Il y a des matins où ça peut servir. »

*souvenir_constance = 1*

Constance fait de la place à Éléonore.

« Tu ne dormais jamais, petite. »

Sa fille s’assied près d’elle.

« Raconte-moi. »

*souvenir_constance ≠ 1*

Constance fait de la place à Éléonore.

« Ah, c’est vous. J’espérais bien que vous passeriez. Rappelez-moi votre prénom ? »

« Éléonore. »

« Je savais que j’aimais bien ce prénom. »

→ Le dispensaire

## Le dispensaire

Gaspard et sa fille consacrent une partie de leur fortune à rebâtir Karn. Ysilde les rejoint sur le chantier.

Le premier bâtiment qu’on relève dans la ville où on a laissé mourir les malades, c’est un dispensaire.

Il a deux portes. La première donne sur la rue. Par l’autre, on accède à une cour où les enfants peuvent jouer en attendant leur tour.

Le serrurier en a livré les clés à Ysilde.

« J’en fais quoi ? »

« La nuit, si vous voulez fermer… »

« Et les malades, la nuit, ils font quoi ? »

Le premier hiver, Ysilde refuse obstinément qu’on lui donne son nom. Elle finit par accepter à deux conditions.

Que les soins soient gratuits pour les plus démunis.

Et qu’on cesse une bonne fois pour toutes de lui demander si elle sait encore jeter des sorts.

Pour la première, elle a obtenu un papier signé de Gaspard.

Pour la seconde, elle attend toujours.

→ Le carnet et le contrat

## Le carnet et le contrat

Vous étalez vos affaires sur le lit du Sanglier boiteux.

Votre couteau. Votre bourse. Votre carnet.

Vous ouvrez le carnet à la première page. Sous votre nom, une seule ligne.

Ramener Éléonore Veyr à son père.

Vous barrez la ligne. Au bout d’un moment, vous rouvrez le carnet. Vous aviez oublié quelque chose.

Vous ajoutez la date.

Dans le couloir, Berthe s’arrête devant votre porte.

« Vous partez ? »

- Reprendre la route et votre métier. → Une quatrième raison · *avenir = route*
- Aider à reconstruire Karn. → Trois jours de pluie · *avenir = karn*
- Rester à Brumeval. → Le prix au mois · *avenir = brumeval*

## Une quatrième raison

Une lettre de Perrine vous rattrape à deux jours de la frontière. Elle vous demande si vous pourriez venir donner un coup de main. Elle a perdu la trace d’un homme à qui elle doit remettre un pli.

Aucune mention du prix.

Vous vérifiez au dos.

Rien non plus.

Il existe trois bonnes raisons de se rendre à Brumeval.

Vous en avez finalement découvert une quatrième.

Certaines personnes méritent qu’on revienne.

Même gratuitement.

- Refermer le livre. → Le poids de la vérité

## Trois jours de pluie

Vous allez trouver Ysilde avec une liste des choses que vous savez faire. Vous avez eu le temps d’y réfléchir pendant la montée.

Elle vous laisse aller jusqu’à la deuxième.

« Les interrogatoires, on verra plus tard. Tenez. »

Elle vous tend un marteau et vous montre le toit du dispensaire.

« Vous savez poser des tuiles ? »

Vous levez les yeux vers le ciel. Trois jours de pluie en perspective.

« Je vais apprendre. »

- Refermer le livre. → Le poids de la vérité

## Le prix au mois

« Je descends », dites-vous.

Vous laissez le sac ouvert sur le lit. Dans l’escalier, vous croisez un voyageur chargé de deux malles. Il se plaque contre le mur pour vous laisser passer.

« Ils ont encore des chambres ? »

« Une de moins. »

Au Sanglier boiteux, Berthe pose un bol de soupe devant vous.

« Alors, cette chambre, je vous la garde encore combien de nuits ? »

« Vous me feriez un prix au mois ? »

Elle sourit.

« Toujours payable d’avance. »

- Refermer le livre. → Le poids de la vérité

*Fin complète. Revenir au choix ramène au clocher, avant l’engagement.*
