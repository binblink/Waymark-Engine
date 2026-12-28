# Les mensonges des vivants · Avant les grilles

[La nuit au gué](05-La-nuit-au-gue.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_quatre.json) · [Détours](../../Les-Cloches-de-Karn/12-Quetes-annexes.md)

II.09, jour 4. Le marché et le sentier sont facultatifs. Les deux restent accessibles dans chaque ordre avant la confirmation du départ chez les Veyr.

## Seize

Au matin, vous trouvez deux bols sur la table. Le manteau de Colin n’est plus devant le feu.

« Il est parti quand ? »

« Au petit jour, dit Ysilde. Il voulait être au poste avant la relève. »

Vous recomptez les fiches du mur. Seize. Aubin a droit à trois lignes. Pour certains, il y a tout juste un nom.

Eux, au moins, quelqu’un les compte.

« Et à Karn, qui tenait les comptes ? »

« Les comptes de quoi ? »

« Des gens. Quelqu’un devait bien savoir qui habitait où. »

Ysilde essuie ses mains sur son tablier.

« Vous devriez voir la bibliothèque des Veyr. Le père de Gaspard y gardait des papiers qui dataient déjà du père de son père. »

- « Et Gaspard, il garde quoi ? » → Avant de partir

## Avant de partir

« Tout, dit Ysilde. Surtout ce qui concerne Karn. »

*rencontre_garcon = 1*

« Si Éléonore est partie retrouver sa mère, je perds mon temps ici. »

« Une fois à Karn, vous irez où ? »

« Au clocher. »

« Et si elle n’a pas pu y entrer ? »

Vous regardez les seize fiches. Vous avez passé une partie de la nuit à chercher un cordonnier dans un bois. Là-haut, il faudra fouiller une ville.

« Qu’est-ce qu’elle a lu sur sa mère, dans cette bibliothèque ? »

« Ça, il faudra le demander à son père. »

Vous commencerez par la bibliothèque.

*rencontre_garcon = 0*

« Éléonore les a vus, ces papiers ? »

« Elle a grandi au milieu. »

Vous retrouvez dans votre carnet les mots du signet d’Éléonore.

« Elle écrivait que son père avait dépensé une fortune pour trouver quelqu’un qui parle aux morts. J’aimerais bien savoir ce qu’elle avait trouvé chez elle. »

« Alors commencez par là. »

Ysilde vous explique le chemin. Depuis le marché, monter jusqu’au parvis. Prendre la rue qui longe le mur de l’église. Au bout, deux grilles en fer.

- Préparer votre sac avant de partir. → La dernière potion

## La dernière potion

Vous allez prendre votre sac. Une fiole dépasse de la poche de côté.

« C’est pour moi ? »

« C’est pour vous montrer qu’elle rentre », dit Ysilde.

Elle la retire et la pose sur la table.

« Douze couronnes. C’est la dernière. »

« Je croyais que vous soigniez les gens pour rien. »

« Les soins, c’est gratuit. Les fioles, je les vends. »

Bourse : {couronnes} couronnes. Potions : {potions} sur 3.

- Retourner à Brumeval. → Le départ de Lise
- *potion_ysilde_j4 = 0 et couronnes ≥ 12 et potions < 3* Acheter la potion et partir (12 couronnes). → Le départ de Lise

## Le départ de Lise

À la porte sud, une voiture attend qu’on lui remette une roue. Lise est assise sur une borne, un panier sur les genoux.

« Je vais chez ma sœur. Enfin, si le cocher arrive à retrouver son écrou. »

*malle_lise = intacte*

Elle vous donne un petit pain. Deux épis côte à côte sur la croûte.

« Le deuxième, c’est pour le service rendu. »

« J’aurais préféré un deuxième pain. »

*malle_lise = bourse*

Elle recompte ses pièces et les verse dans la main du cocher. Le petit tampon de bois pend à son poignet.

« Et pour le retour ? » demandez-vous.

« Ma sœur me prêtera de quoi rentrer. Elle aurait eu plus de mal à me refaire ça. »

Elle fait tourner le tampon au bout de sa ficelle.

*malle_lise = perdue et lise_ignoree = 0*

Elle se serre dans un châle trop grand.

« Ma voisine me l’a prêté. On m’a pris ma malle hier. Vous pourriez me décrire les deux types ? »

*malle_lise = perdue et lise_ignoree = 0 et (peage = libre ou peage = defaite)*

« Ce sont deux hommes du péage. Le frère du chef et le bouclé qui surveillait les pâtures. »

Vous répétez ça au garde de la porte. Il note leur signalement.

*malle_lise = perdue et lise_ignoree = 0 et peage ≠ libre et peage ≠ defaite*

Vous donnez leur signalement au garde de la porte. Il le note au dos de sa feuille.

*lise_ignoree = 1*

« On m’a volé ma malle hier. Même mon châle était dedans. »

Vous revoyez le couvercle qui s’ouvre sur les marches. Vous êtes passé sans vous arrêter.

Sous la voiture, le cocher pousse un cri de joie. Il ressort avec l’écrou entre les dents.

*choix_garcon = libre*

Pendant qu’il remonte la roue, le garde de la porte soulève la bâche, ouvre les coffres et passe sa pique sous les banquettes.

« Vous cherchez quoi ? » demande Lise.

« Un garçon. »

- Aider Lise à monter. → La relève du matin

## La relève du matin

Vous attendez que la voiture ait passé la porte avant de remonter vers le marché.

Sur la place, la couturière est au pied des marches.

« Vous avez cherché chez les tanneurs ? » demande-t-elle au garde.

*choix_garcon = libre*

Elle attend que le garde soit rentré pour venir redresser le col de votre chemise.

« Hier, vous m’avez fait signe que non. »

« Il me l’avait demandé. »

« Je sais. Il me l’a dit. »

Elle lisse un pli du pouce.

« Il a mangé ? » demandez-vous tout bas.

« Pour trois. »

« Vous deviez pas prendre la route ? »

« Ils ont des hommes sur les routes. Et moi, j’ai des clientes. »

Elle se penche à votre oreille.

« Il est chez la voisine qui me donne ses ourlets. »

*garcon_entendu = 1 ou choix_garcon = promesse ou choix_garcon = voyage*

Le garde lui répond qu’il n’y a rien de neuf.

« Vous voyez bien, dit-elle. Lui non plus, il a rien trouvé. »

C’est vous qu’elle montre.

Elle lève la main comme hier. Vous glissez les vôtres dans vos poches.

*rencontre_garcon = 0 et garcon_entendu = 0 et ordre_detention = 0*

« Hier, vous m’avez demandé les granges », lui rappelle le garde.

« Et vous les avez faites ? »

Le garde consulte sa feuille.

« Il en reste deux. »

Elle s’assoit sur la première marche.

« Bon. Je vous attends. »

De l’autre côté du puits, la porte de l’atelier d’Aubin est fermée.

- Aller voir l’atelier. → Le clou

## Le clou

Un papier est cloué dans la porte. Pour l’empêcher de se déchirer, quelqu’un a glissé une rondelle de cuir sous la tête du clou.

Douze couronnes pour abattre les loups du sentier des bergers. S’adresser à l’enclos, après le gué.

*bottes_vues = 1*

Il avait dit qu’il vous laisserait l’avis. Il a même pris la peine de le mettre à hauteur de vos yeux.

Le marchand de l’étal jaune vous voit toucher le cuir.

« Le cordonnier a cloué ça hier soir. Si vous cherchez à gagner un peu d’argent, j’ai mieux. »

« Mieux que douze couronnes ? »

« De quoi faire payer le doyen. »

Il soulève le coin d’un reçu. Un sceau de cire rouge y pend.

- Ouvrir le carnet à la page de Brumeval. → Brumeval, jour 4

## Brumeval, jour 4

Deux affaires sur la place. Au bout de la rue de l’église, les grilles des Veyr.

- *sort_recu = 0* Examiner l’offre du marchand → Le prix du silence
- *sort_loups = 0* Retrouver les bergers au-delà du gué → Les sonnailles
- Prendre la rue de l’église → La rue de l’église

## Le prix du silence

« De l’huile, dit le marchand. Pour éclairer le gué. Depuis que les gens disparaissent, vous savez combien ça rapporte au doyen ? »

« Deux sous de moins que prévu, la dernière fois que je l’ai vu. »

Vous vous souvenez du gamin venu réclamer son dû au Sanglier.

Le marchand déplie son reçu juste assez pour vous montrer le sceau du conseil.

« Six couronnes et vous saurez le reste. »

Sous son coude, un carnet de souches est ouvert. Sur la dernière, vous lisez le nom du lampiste et le numéro du bon de livraison. Quarante-sept. Payé en espèces par la garde.

Le marchand a signé en bas.

- *couronnes ≥ 6* Payer six couronnes pour lire l’original. → Le bon quarante-sept
- Négocier un aperçu. → eloquence 9 · réussite, Le bon quarante-sept · échec, Le prix ferme
- Relever le numéro et chercher le lampiste. → Le lampiste
- Le laisser chercher un autre client. → Le client suivant

## Le prix ferme

Le marchand replie son reçu.

« Vous payez pour voir. Si je vous le montre, vous allez payer pour quoi ? »

« Pour le plaisir de vous revoir ? »

Il rentre le papier dans sa manche.

Un homme vient chercher deux mèches pour sa lanterne. Le marchand les coupe à la même longueur, à un fil près.

Le carnet est toujours ouvert sous vos yeux.

- *couronnes ≥ 6* Payer six couronnes pour lire l’original. → Le bon quarante-sept
- Relever le numéro et chercher le lampiste. → Le lampiste
- Le laisser chercher un autre client. → Le client suivant

## Le lampiste

Le lampiste tient boutique au fond de la halle. Des dizaines de petits carreaux de verre sèchent sur un linge.

« Bon quarante-sept ? Attendez que je retrouve les doubles du conseil. »

Il tire une liasse de dessous le linge. Un carreau se soulève avec.

« Tenez donc ça au lieu de me regarder. »

Vous le décollez pendant qu’il cherche.

« Voilà. Une livraison pour les lanternes du gué. Payée par le conseil. »

« Et combien de livraisons ce jour-là ? »

« Une. J’ai tout déchargé moi-même. »

Vous recopiez la date et le numéro. Vous reconnaissez la signature au bas du reçu.

- Retourner à l’étal jaune. → Le bon quarante-sept

## Le bon quarante-sept

*recu_paye = 1*

Le marchand empoche vos six couronnes. Vous dépliez le reçu sur le comptoir et gardez la main sur le bord du papier.

*copie_lampiste = 1*

Vous ouvrez votre carnet à côté du sien.

« Le lampiste m’a montré le double. Vous voulez qu’on vérifie ensemble ? »

Le marchand sort l’original et le pose à côté de la souche.

*recu_paye = 0 et copie_lampiste = 0*

« D’accord. Juste la date et le numéro. »

Il pose le reçu à côté de la souche. Son pouce cache la signature.

Sur la souche, la garde a payé le jour de la livraison. Sur le reçu du conseil, le lendemain. Dans les deux cas, le bon porte le numéro quarante-sept.

« Une seule livraison, dites-vous. Et deux paiements. »

« Vous voyez bien que le doyen… »

« Montrez-moi qui a signé pour les encaisser. »

*recu_paye = 0 et copie_lampiste = 0*

Vous tapotez son pouce. Il le retire.

Vous comparez les deux signatures. La sienne, les deux fois.

*recu_paye = 1*

« Rendez-moi mes six couronnes. »

« Vous avez payé pour voir le reçu. Vous l’avez vu. »

Le marchand baisse la voix.

« Quatre couronnes pour oublier ce que vous avez vu. »

- Exiger qu’il rembourse la garde. → Le compte est bon
- Réclamer l’huile pour les familles. → La seconde livraison
- Accepter quatre couronnes et me taire. → Quatre couronnes

## Le compte est bon

*recu_paye = 1*

Vous tendez le reçu au sergent dès qu’il arrive.

Le sergent compte les pièces sur le comptoir. Il en repousse une du bout de l’ongle.

« Celle-là, elle est rognée. »

Le marchand la remplace.

« Je vais avoir besoin d’un reçu », dit-il.

Le sergent cesse de compter.

« Vous êtes sûr ? »

- Revenir au puits. → Brumeval, jour 4

## La seconde livraison

*recu_paye = 1*

Le marchand roule un tonnelet sur la place. Alors seulement, vous lui rendez le reçu.

*recu_paye = 0*

Le marchand roule un tonnelet sur la place.

Vous allez chercher le lampiste.

« Vous pouvez rester le temps qu’il soit vide ? »

« Si vous me trouvez une chaise. »

Une femme vient avec une lampe. Une autre apporte une bouteille et un entonnoir. Quand vous repassez devant l’étal, le lampiste est assis sur le tonnelet vide. Il a gardé l’entonnoir.

- Revenir au puits. → Brumeval, jour 4

## Quatre couronnes

*recu_paye = 1*

Le marchand vous compte quatre couronnes. Vous lui rendez le reçu.

*recu_paye = 0*

Vous tendez la main. Le marchand y compte quatre couronnes.

« Et le reçu ? » demandez-vous.

Il le déchire en petits morceaux, puis s’en sert pour caler le pied de sa balance.

Vous le regardez ranger ses mèches et fermer sa caisse. Il a fini sa journée.

- Revenir au puits. → Brumeval, jour 4

## Le client suivant

Vous laissez le marchand à ses comptes.

Derrière vous, il appelle déjà quelqu’un d’autre.

« Vous qui passez tous les soirs devant les lanternes, vous savez combien ça rapporte au doyen ? »

La femme qu’il a arrêtée pose son panier.

Elle a l’air d’avoir tout son temps.

- Revenir au puits. → Brumeval, jour 4

## Les sonnailles

Vous repassez le gué. Près de l’enclos, un berger enveloppe les battants de ses sonnailles dans des chiffons.

« Vous avez peur de réveiller les loups ? »

« Je veux entendre s’ils approchent. »

Il vous en accroche deux à la ceinture.

« Vous pouvez aussi leur faire assez de bruit pour qu’ils aillent voir ailleurs. Mais les douze couronnes, c’est pour les deux bêtes. »

Au-delà des enclos, le sentier se divise autour du rocher où vous avez perdu Aubin.

« Elles descendent par où ? »

Le berger montre le col.

« Pour descendre, elles prennent le sentier. Pour remonter, elles suivent les gens. »

« Quels gens ? »

« Ceux de la nuit. On leur crie de rentrer. Ils tournent même pas la tête. »

- Reprendre le sentier de jour. → Un pied nu
- Rendre les sonnailles et rentrer. → Les barrières

## Un pied nu

À l’abri du rocher, la terre a gardé les marques de deux semelles cloutées. L’une des traces s’arrête net.

La terre est labourée. Un bout de cuir, percé de part en part, dépasse d’une motte.

Un peu plus loin, cinq orteils imprimés dans la boue.

Vous suivez les pas. À gauche, une botte. À droite, un pied nu. La foulée a à peine changé.

Dans une des empreintes, une patte de loup a écrasé la marque du gros orteil.

*bottes_vues = 1*

Vous revoyez le lacet encore noué sur l’établi. Le loup a gardé la botte entre les dents. L’homme a continué sans elle.

Ce marcheur-là, ce n’était pas Aubin. Lui avait déjà les deux pieds nus dans la rivière.

Deux loups vous observent du haut du ressaut.

- *piste_ratee = 0* Repérer leur descente. → perception 12 · réussite, Au-dessus de l’abreuvoir · échec, La dalle
- Examiner la boue au ruisseau. → La rive molle
- *ressaut_rate = 0* Gravir le ressaut. → agilite 12 · réussite, De toutes vos forces · échec, Le ressaut
- Affronter les deux loups. (Combat · soins possibles au retour) → La meute
- Revenir à l’enclos. → Les barrières

## La dalle

Vous montez droit dans la pente, les yeux au sol. Sur une dalle de granit, les traces se perdent.

Vous faites deux fois le tour avant de reconnaître les marques de vos propres bottes.

Au-dessous, le ruisseau passe sous les branches. Là au moins, le sol est meuble.

- Examiner la boue au ruisseau. → La rive molle
- *ressaut_rate = 0* Gravir le ressaut. → agilite 12 · réussite, De toutes vos forces · échec, Le ressaut
- Affronter les deux loups. (Combat · soins possibles au retour) → La meute
- Revenir à l’enclos. → Les barrières

## Le ressaut

La pierre se détache sous votre main.

Vous redescendez sur les fesses et finissez assis dans la bruyère, une sonnaille sous chaque cuisse.

En haut, deux museaux pointent au bord du rocher.

Vous dégagez les sonnailles et vous vous relevez.

- *piste_ratee = 0* Repérer leur descente. → perception 12 · réussite, Au-dessus de l’abreuvoir · échec, La dalle
- Examiner la boue au ruisseau. → La rive molle
- Affronter les deux loups. (Combat · soins possibles au retour) → La meute
- Revenir à l’enclos. → Les barrières

## La rive molle

Le ruisseau fait un coude au pied du col. Sur la rive molle, les empreintes des moutons se comptent par centaines.

Vous remontez jusqu’au dernier abreuvoir. Plus haut, les sabots disparaissent.

Les pattes, elles, continuent.

Deux séries de traces longent celles du marcheur. Au pied d’un sapin, elles quittent le sentier et filent dans la pente.

Au-dessus de vous, de grandes plaques de mousse pendent du rocher.

- Contourner le ressaut et examiner la mousse. → La coulée

## La coulée

Vous atteignez le col par le long détour des pâtures.

La mousse a été arrachée sous les racines. Vous y trouvez des poils gris et, tout au fond, une touffe de laine sale.

Entre les sapins, vous voyez le dernier abreuvoir. De là, les bêtes peuvent suivre un homme seul jusqu’au col sans jamais se montrer.

Les bergers surveillent le mauvais côté.

- Montrer le passage aux bergers. → La ronde
- Affronter les deux loups. (Combat · soins possibles au retour) → La meute
- Revenir à l’enclos. → Les barrières

## Au-dessus de l’abreuvoir

De l’autre côté du ressaut, vous trouvez des poils gris dans la mousse arrachée. La pente descend droit sur le dernier abreuvoir. Depuis l’enclos, les bergers ne voient rien.

Une autre piste rejoint le sentier au-dessus du rocher où vous avez perdu Aubin.

Deux pieds nus, cette fois. Par-dessus, l’empreinte d’une patte.

« Aubin ? »

Vous avez dit son nom tout haut.

Vous suivez les pas jusqu’au col. Ils continuent sur l’autre versant, vers le nord.

Vous coincez une branche entre deux pierres pour retrouver la piste.

- Montrer le passage aux bergers. → La ronde
- Affronter les deux loups. (Combat · soins possibles au retour) → La meute
- Revenir à l’enclos. → Les barrières

## La meute

*Combat contre deux loups. Aucun dialogue.*

- Victoire → Douze couronnes
- Fuite → La clôture
- Défaite → Au pied du talus

## La ronde

Le berger vous accompagne jusqu’à l’abreuvoir. Vous lui montrez les empreintes qui montent vers le col et les poils pris dans la mousse.

Il détache une sonnaille de votre ceinture.

« Tant qu’on restera en bas à les attendre… »

Il laisse la phrase en suspens et se met à grimper.

À votre retour à l’enclos, deux hommes prennent déjà le chemin du col. Un troisième ira les relever avant la nuit.

- Reprendre le chemin du gué. → Avant de traverser

## De toutes vos forces

Vous vous hissez sur la corniche et retirez les chiffons. Un des loups vous tourne le dos. L’autre vous a déjà vu.

Vous secouez les sonnailles de toutes vos forces.

En bas, le berger comprend. Il enlève les chiffons qui restent et lance son troupeau sur le chemin.

Le vallon entier résonne. Quand le bruit retombe, les deux bêtes sont sur l’autre versant.

- Reprendre le chemin du gué. → Avant de traverser

## Douze couronnes

Vous revenez chercher le berger. Il tient à voir les deux carcasses.

La montée est longue. Il ne vous demande qu’une chose.

« Vous en avez vu d’autres ? »

« Non. »

Il s’accroupit près du plus gros et lui soulève la babine avec un bout de bois. Un fil de cuir est resté entre deux dents.

Le berger vous paie sur place.

- Reprendre le chemin du gué. (Prime de 12 couronnes) → Avant de traverser

## Au pied du talus

Vous reprenez vos esprits au bruit des sonnailles. Le berger et ses chiens vous ont tiré au pied du talus.

« Vous pouvez marcher ? »

Vous essayez. Au deuxième pas, il vous passe un bras autour de la taille.

Les loups sont encore là-haut. Avant même de vous laisser partir, le berger fait rentrer les moutons.

- Reprendre le chemin du gué. → Avant de traverser

## La clôture

Vous passez la clôture en vous accrochant aux piquets. Les chiens se précipitent à votre rencontre.

Pour une fois, ça vous fait plaisir.

Les loups s’arrêtent à bonne distance des chiens. À peine le berger leur tourne-t-il le dos qu’ils reviennent sur le chemin. Il ferme l’enclos.

- Reprendre le chemin du gué. → Avant de traverser

## Les barrières

Vous rendez les deux sonnailles au berger.

« Je vais rentrer les bêtes », dit-il.

Il appelle ses chiens. Les moutons se serrent pour franchir la barrière.

Il reste plusieurs heures de jour.

- Reprendre le chemin du gué. → Avant de traverser

## Avant de traverser

Sur le chemin du retour, vous faites halte au bord du gué. De l’autre côté de l’eau, la route remonte vers Brumeval.

*combat_loups = 1*

La cheminée d’Ysilde fume encore. Vous pouvez passer chez elle pour vous faire soigner avant de traverser.

Vous vérifiez ce qu’il vous reste dans votre sac. Une fois chez les Veyr, si les choses tournent mal, vous devrez vous débrouiller avec ça.

*potion_ysilde_j4 = 0*

Il restait une potion chez Ysilde ce matin. Elle en demandait douze couronnes.

Bourse : {couronnes} couronnes. Potions : {potions} sur 3.

- *soins_ysilde_j4 = 0 et combat_loups = 1* Demander des soins à Ysilde. (Tous les PV · une fois aujourd’hui) → Chez Ysilde
- *potion_ysilde_j4 = 0 et couronnes ≥ 12 et potions < 3* Acheter la potion (12 couronnes). → La chaussette
- Revenir directement au marché. → Brumeval, jour 4

## Chez Ysilde

Ysilde vous fait asseoir sur le banc, devant la cabane. Elle a encore les manches retroussées et les mains pleines de farine.

« Vous allez me laisser le temps de faire mon pain ? »

« Je peux le pétrir pendant que vous vous occupez de moi. »

Elle examine vos mains.

« Surtout pas. »

Vous avez retrouvé vos forces.

*potion_ysilde_j4 = 0*

« Il vous reste la potion de ce matin ? »

« Douze couronnes, dit Ysilde. Ça aussi, ça n’a pas changé. »

Bourse : {couronnes} couronnes. Potions : {potions} sur 3.

- Traverser le gué et revenir au marché. → Brumeval, jour 4
- *potion_ysilde_j4 = 0 et couronnes ≥ 12 et potions < 3* Acheter la potion (12 couronnes). → La chaussette

## La chaussette

*soins_ysilde_j4 = 0*

Vous frappez à la porte de la cabane. Ysilde vous ouvre, de la farine jusqu’aux coudes.

Vous comptez douze couronnes sur la table. Ysilde vous tend la fiole.

« Vous avez de quoi l’envelopper ? »

Vous lui montrez une chaussette de rechange.

« Elle est propre », précisez-vous.

Ysilde vous prend la fiole des mains, vérifie le bouchon et vous la rend.

Bourse : {couronnes} couronnes. Potions : {potions} sur 3.

- *soins_ysilde_j4 = 0 et combat_loups = 1* Demander des soins à Ysilde. (Tous les PV · une fois aujourd’hui) → Chez Ysilde
- Traverser le gué et revenir au marché. → Brumeval, jour 4

## La rue de l’église

En haut des marches, vous laissez l’église sur votre droite. La rue longe le mur puis tourne entre deux jardins.

Au bout, vous apercevez les grilles des Veyr. Un garde fait les cent pas devant la première.

Vous vérifiez que votre arme ne coince pas dans son fourreau. C’est une habitude qui vous a déjà sauvé la vie. Une autre consiste à la laisser dedans aussi longtemps que possible.

Une fois aux grilles, vous n’aurez plus le temps de revenir au marché.

- Retourner au marché. → Brumeval, jour 4
- Clore les préparatifs et avancer. ({pv}/{pv_max} PV · Potions : {potions} · Combats possibles) → Les grilles des Veyr

## Les grilles des Veyr

À travers les barreaux, vous apercevez une file de caisses ouvertes. Des livres, par dizaines. Sur le côté de l’une d’elles, on a écrit à la craie « à vendre ».

« Vous venez pour l’inventaire ? » demande le garde.

« C’est encore possible ? »

« Le clerc a fini ce matin. Parti comme un voleur, d’ailleurs. »

« Il manquait quelque chose ? »

« Quand il manque quelque chose, il reste jusqu’à ce qu’on le retrouve. »

Le garde regarde les caisses.

« Là, j’ai comme l’impression qu’il a trouvé. »

- Demander à voir Gaspard. → Le couvercle
- Chercher une autre entrée. → La porte des caisses
