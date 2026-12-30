# Les mensonges des vivants · Les portes du village

[Le refuge](01-Le-refuge.md) · [La maison de Lise](03-La-maison-de-Lise.md) · [Sous l’église](04-Sous-l-eglise.md) · [La nuit au gué](05-La-nuit-au-gue.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_trois.json)

II.05, jour 3. La relève se joue avant la première ouverture de la carte. Les autres visites sont libres. Un échec au lavoir coûte deux PV sans descendre sous un PV.

## Les portes du village

À votre retour sur la place, Aubin est en train de déclouer sa toile rouge.

« Vous remballez déjà ? »

« J’ai du travail à l’atelier. Venez donc voir ce qu’on m’a apporté. »

Du menton, il vous montre la porte juste derrière son étal.

Une femme traverse la place. Elle demande à Aubin de lui prêter une brouette.

« Vous allez au lavoir avec toute cette eau ? » demande Aubin.

« J’essaie de sauver mes draps avant qu’ils passent sous le pont. »

Il pousse une brouette vers elle.

« C’est où, le lavoir ? » demandez-vous.

« À gauche avant le pont du moulin. Sous le cimetière. »

*moulin_visite = 1*

Hier, la marche du moulin a failli vous coûter une cheville. Vous rouvrez votre carnet à la page du mur. Hugues, meunier. Boitait à gauche.

*moulin_visite = 0*

Au bout de la rue, on aperçoit la roue du moulin. Vous avez encore en tête une ligne du mur d’Ysilde. Hugues. Meunier.

À côté du dessin de l’église, vous notez la question que vous avez posée à Ysilde. Avec qui Aldren prend-il ses repas ?

- Traverser la place. → La relève

## Brumeval, jour 3

Depuis le puits, choisissez votre prochaine visite ou reprenez le chemin du gué.

- *eglise_j3 = 0* Retourner voir Aldren → Le repas
- *sort_alliances = 0* Traverser le pont du moulin → La marche
- *lavoir_fini = 0* Descendre au lavoir → La voix du lavoir
- *bottes_vues = 0* Entrer chez Aubin → Trois bottes
- Prendre le chemin du gué → Le chemin du gué

## Le chemin du gué

Au bout de la place, vous rouvrez votre carnet. Sur la page de cette nuit, vous reconnaissez votre écriture. Vous ne vous souvenez toujours pas d’avoir tenu la plume.

*sort_alliances = 0*

Au moulin, quelqu’un doit bien avoir connu Hugues.

*lavoir_fini = 0*

Le lavoir est à gauche avant le pont.

*bottes_vues = 0*

Aubin vous attend à son atelier.

*eglise_j3 = 0*

Vous n’avez toujours pas revu Aldren. À côté de son nom, vous dessinez une petite cuillère.

Un homme passe avec une charrette de bois. Vous vous écartez pour le laisser sortir du village.

C’est aussi votre chemin. Si vous voulez dormir chez Ysilde ce soir, il faudra franchir le gué avant la nuit.

- Revenir sur la place. → Brumeval, jour 3
- Rejoindre Ysilde avant la nuit. (Les affaires du village s’arrêtent ici.) → La main levée

## La marche

*moulin_visite = 1*

Cette fois, vous enjambez le creux de la marche.

« Alors ? » demande la meunière en vous voyant entrer.

« Personne n’a réclamé la bague. »

Elle tire le cordon de son col. Les deux alliances s’entrechoquent.

*moulin_visite = 0*

À l’entrée du moulin, votre pied s’enfonce dans le creux d’une marche.

« Un jour, quelqu’un va se tuer là-dessus », dit la meunière.

Elle vous demande si on vous a parlé d’une alliance perdue. Elle en porte deux au bout d’un cordon.

« La petite est à moi. La grosse, je l’ai trouvée dans la farine. »

Elle met de l’eau à chauffer et sort deux tasses.

« Je ne reste pas. »

« Je sais. »

« Vous avez connu un meunier qui s’appelait Hugues ? » demandez-vous.

« Ici ? »

« Oui. Il boitait un peu. »

Elle secoue la tête.

« S’il m’a vendu du grain, j’ai son nom quelque part. »

- Lui demander son livre de comptes. → Les comptes du moulin

## Les comptes du moulin

La meunière pose un gros livre sur la balance. Le plateau descend d’un coup.

« Si vous cherchez un fournisseur, commencez par la fin. »

Vous y trouvez le prix du seigle et les noms de trois fermiers. Aucun Hugues.

Au début du livre, vous trouvez une colonne de chiffres barrés. Tous les mois, la même somme sortait de la caisse.

« Vous remboursiez quoi ? »

« Le moulin. J’ai fini de le payer au printemps. »

Vous posez le livre sur le comptoir.

*initiales_moulin = 1*

Vous avez noté les lettres gravées dans les alliances. M et H sur la grande. H et M sur la petite.

- Remonter les versements jusqu’à l’emprunt. → intelligence 12 · réussite, Le cordon ou Deux signatures si les initiales sont connues, puis l’anniversaire · échec, Trois lignes de trop
- *initiales_moulin = 0* Examiner les deux alliances. → Le cordon
- *initiales_moulin = 1* Chercher les initiales dans les signatures. → Deux signatures

## Trois lignes de trop

En remontant les versements, vous tombez sur une page où la même somme figure trois fois.

« Vous avez payé trois mois d’un coup ? »

« J’aurais bien aimé. »

La meunière tourne le livre vers elle.

« Là, c’est le charpentier. Et ça, c’est ce que je lui devais encore après lui avoir donné deux sacs de farine. »

« Vous vous y retrouvez, vous ? »

« La plupart du temps. »

*initiales_moulin = 0*

Elle se penche sur les comptes. Les deux alliances glissent hors de son col.

*initiales_moulin = 1*

Sur les pages de gauche, les clients ont signé à côté de leur nom. Vous avez encore les initiales des deux alliances dans votre carnet.

- *initiales_moulin = 0* Examiner les alliances. → Le cordon
- *initiales_moulin = 1* Comparer les initiales aux signatures. → Deux signatures

## Le cordon

La meunière défait le nœud du cordon. Elle passe la petite bague à son doigt et vous tend l’autre.

« Il y a quelque chose d’écrit dedans », dites-vous.

« Ah bon ? »

Vous dégagez un peu de farine du bout de l’ongle. Un M, puis un H.

« Et dans la vôtre ? »

Elle la retire et l’approche de la fenêtre.

« H et M. »

« Comment vous vous appelez ? »

« Margot. »

Cette fois, c’est elle qui rouvre le livre.

- Chercher les deux initiales côte à côte. → Deux signatures

## Deux signatures

Margot, puis Henri. Vous trouvez les deux noms ensemble à quatre reprises.

« Henri, c’est un client. Il vient tous les jeudis. »

Au bas d’une autre page, deux signatures se touchent. Quelqu’un a tracé un H si grand que la dernière boucle du M s’y est prise.

Vous dépliez le coin de la feuille.

Cette fois, le prénom est écrit en toutes lettres.

Hugues.

Vous gardez un doigt sur la ligne et ramenez le livre vers vous.

*Si le calcul des versements a réussi*

Vous remontez quelques pages et vous lui montrez trois lignes, sur trois années différentes.

« Deux couronnes. Tous les ans, le même jour. Vous savez ce que c’était ? »

Margot approche le livre de la fenêtre.

« C’est mon anniversaire. »

Elle tourne une page. Puis une autre.

« Vous croyez que quelqu’un m’achetait quelque chose ? »

Vous tendez la main pour reprendre le livre.

- Lire ce qu’ils ont signé. → L’emprunt

## L’emprunt

Pour l’achat du moulin de Brumeval, Margot et Hugues, son époux, s’engagent à rembourser…

Vous sautez les chiffres et les délais. Ils ont signé tous les deux.

Dans le pli du livre, vous trouvez une liasse de lettres adressées à Margot. Sur la première enveloppe, vous reconnaissez le grand H de la signature.

« Vous avez trouvé mon homme ? » demande la meunière.

Elle vous tourne le dos, occupée à peser un sac de grain.

« Celui de la bague », précise-t-elle.

- Lui montrer l’acte et lui laisser les lettres. → En grosses lettres
- Lui donner la liasse fermée. → Le cachet
- Refermer le livre sans rien dire. → Le propriétaire

## En grosses lettres

Margot relit l’acte. Elle passe le doigt sur sa signature.

« C’est bien moi qui ai écrit ça. »

Elle s’assoit sur un sac de blé.

« Vous le connaissiez ? »

« J’ai lu sa fiche chez Ysilde. Il boitait de la jambe gauche. Et il chantait. »

« Il chantait comment ? »

Vous revoyez la dernière ligne de la fiche.

« Il paraît que le moulin couvrait une bonne partie du bruit. »

Elle rit. Un instant plus tard, elle vous demande une feuille.

« Écrivez son nom pour moi. En grosses lettres. »

- Écrire le nom d’Hugues. → Le clou

## Le clou

Vous écrivez « Hugues » sur toute la largeur de la feuille.

Margot prend un marteau et un clou et vous emmène à l’étage. Sur le lit, il y a deux oreillers. Elle vous demande de tenir le papier bien droit pendant qu’elle le cloue au-dessus de son lit.

« Comme ça, demain matin, je saurai qui c’est. »

En bas, elle range la liasse dans le tiroir de la balance.

« Les lettres, je les lirai ce soir. »

Elle s’arrête sur le seuil.

« Vous croyez que j’aurai oublié que c’est vous qui me l’avez dit ? »

« Je ne sais pas. »

« Alors merci. Au cas où. »

- Revenir sur la place. → Brumeval, jour 3

## Le cachet

« C’est pour vous. »

La meunière essuie ses mains sur son tablier avant de prendre la liasse.

« Vous les avez lues ? »

« Non. »

Elle retourne la première enveloppe. Ses doigts s’arrêtent sur le cachet.

« Vous voulez bien me laisser un instant ? »

Vous attendez dehors, assis sur la marche. Un client arrive avec une brouette de sacs vides. Vous lui tenez la porte.

Près de la balance, il y a une enveloppe ouverte. La meunière lit toujours.

- Revenir sur la place. → Brumeval, jour 3

## Le propriétaire

Vous remettez les lettres à leur place et refermez le livre.

« Rien ? » demande la meunière.

Vous lui rendez le registre.

« S’il se présente, je lui dirai de passer vous voir. »

Le nœud du cordon a glissé. Elle s’efforce de le resserrer derrière sa nuque. Vous lui donnez un coup de main.

« Merci. J’aimerais bien qu’il la récupère. »

Sur le seuil, vous posez le pied gauche dans le creux de la marche. Votre botte y tient tout entière.

- Revenir sur la place. → Brumeval, jour 3

## Trois bottes

Aubin a posé trois bottes sur son établi. Deux gauches et une droite.

« Un type a essayé de me vendre ça hier. »

« Combien ? »

« Trois couronnes. »

« Pour trois bottes ? »

« C’est surtout les deux pieds gauches qui m’ont fait hésiter. »

Il vous en tend une. Le cuir du talon est percé de part en part.

« Regardez les deux autres. »

## Les talons

Les mêmes trous, au même endroit.

« Des loups ? » demandez-vous.

« C’est ce que je me dis. Le type les a ramassées sur le sentier des bergers. »

*botte_recousue = 1*

Vous examinez le talon de votre botte gauche.

« Celle-là, je l’ai recousue hier, dit Aubin. Je l’aurais vu. »

*botte_recousue = 0*

Il jette un coup d’œil à votre botte gauche.

« Vous, par contre, c’est toujours le même trou. »

- Demander où commence le sentier. → Le sentier des bergers

## Le sentier des bergers

« De l’autre côté du gué, dit Aubin. À la lisière. »

« Vous les avez payées combien, finalement ? »

« Un sou. Pour le cuir. »

Vous retournez la plus petite des trois. Le lacet est encore noué.

« Et leurs propriétaires ? »

« J’espérais qu’ils passeraient les réclamer. »

Aubin remet les bottes sur l’établi.

« Les bergers vont mettre une prime. Si ça vous intéresse, passez demain matin. Je vous clouerai l’avis sur la porte. »

- Revenir sur la place. → Brumeval, jour 3

## La voix du lavoir

Avant le pont, vous tournez à gauche. La brouette d’Aubin est renversée au bord du bassin.

« Par ici ! » crie Tobin.

Le fossoyeur est à genoux devant une grille. Sa corde passe par-dessus la grille, dans l’ouverture entre le fer et la voûte.

« La femme à la brouette a glissé dans le conduit. J’arrive à lui tenir la tête hors de l’eau, mais elle est coincée. »

## La grille

Un coup d’eau secoue la grille.

« Ouvrez… pitié… »

Au coup suivant, les mêmes mots, la même inspiration, au même endroit.

« Je vais faire sauter les gonds », dit Tobin.

L’eau vous arrive déjà aux chevilles. Si la grille cède, le courant vous emportera tous les deux.

- Chercher d’où vient l’eau. → Un drap dans les pales
- Laisser Tobin appeler du renfort. → Les voisins de Tobin

## Un drap dans les pales

Un bout de drap rouge dépasse de l’eau, disparaît et revient. Il s’est enroulé autour d’une des pales de la roue du lavoir.

À chaque tour, le tissu soulève une nappe d’eau qui retombe dans le conduit.

De l’autre côté d’une poutre, juste au-dessus du déversoir, vous voyez le levier du frein.

Sur votre rive, une vanne permet de dévier le courant vers la rivière. Son contrepoids est coincé au ras du sol.

Un filet d’eau sale coule aussi le long du mur, dans une rigole qui passe sous la clôture du jardin de Tobin.

- Traverser la poutre pour atteindre le frein. → agilite 12 · réussite, Le frein · échec, La margelle
- Soulever le contrepoids avec Tobin. → force 12 · réussite, La vanne · échec, La margelle
- Suivre la rigole jusqu’au jardin. → La trappe de visite

## La margelle

*chute_vanne = 0*

Votre botte glisse sur la pierre mouillée. Vous vous rattrapez à la margelle, le coude en premier.

Un instant, tout votre bras s’engourdit.

« Vous tenez ? » crie Tobin.

« Oui. Et elle ? »

« Elle tient encore ! »

Vous vous hissez sur la berge. La manche de votre chemise est déchirée. En dessous, la peau aussi.

*chute_vanne = 1*

Tobin passe la corde autour d’un poteau et vient vous aider.

Vous soulevez le contrepoids de quelques pouces. La chaîne saute d’un cran. Tobin vous tire en arrière juste à temps.

Vous heurtez le muret du coude. La douleur vous descend jusqu’au bout des doigts.

« Montrez-moi ça », dit Tobin.

« Retournez à la corde. Je passe par le jardin. »

À vos pieds, l’eau qui longe le mur disparaît sous la clôture du jardin.

« Tobin ! On peut entrer chez vous ? »

« La porte est ouverte ! »

- Passer par le jardin. → La trappe de visite

## La trappe de visite

Dans le jardin de Tobin, la rigole se termine sous une trappe en bois. Vous soulevez le battant.

La lavandière lève les yeux vers vous. Elle s’accroche à la corde des deux mains.

« Vous pouvez bouger les jambes ? »

La lavandière secoue la tête. Une vague lui passe sur le visage.

Quand l’eau redescend, vous voyez ce qui la retient. Un panier à linge coincé en travers du conduit lui écrase la cheville.

Une gaffe est accrochée au mur. Vous engagez le crochet dans l’anse du panier.

- Dégager le panier. → L’anse

## L’anse

L’anse vous reste au bout de la gaffe.

Vous jurez. La lavandière aussi.

« Par le fond ! » crie-t-elle.

Vous enfoncez la pointe dans l’osier. Cette fois, le panier bascule. La femme replie sa jambe contre elle.

Vous la soutenez sous les épaules.

« Tobin, venez m’aider ! »

La corde se détend. Vous entendez Tobin courir dans le jardin.

- Rejoindre la lavandière. → Une dernière fois

## Le frein

La poutre tremble sous vos pieds. Vous franchissez les deux derniers pas d’un bond et vous rabattez le levier.

Le bois grince. La roue ralentit.

« Ça descend ! » crie Tobin.

À travers les barreaux, vous voyez enfin la lavandière. Un panier lui plaque la cheville au fond du conduit.

Elle attend que la vague passe, soulève le panier et retire son pied.

Tobin tire sur la corde. La tête de la lavandière passe au-dessus de la grille.

- Repasser sur la berge. → Une dernière fois

## La vanne

Tobin passe la corde autour d’un poteau et vient prendre l’autre bout du contrepoids.

« À trois », dites-vous.

Il soulève à deux. Vous manquez d’y laisser un doigt.

La vanne se lève et le gros du courant se déverse dans la rivière.

Un panier à linge apparaît derrière la grille. La lavandière le soulève des deux mains et dégage sa cheville.

Tobin tire sur la corde. Vous saisissez la main qui passe par-dessus la grille.

- Aider Tobin à la sortir de l’eau. → Une dernière fois

## Une dernière fois

Tobin hisse la lavandière au sec et lui met son manteau sur les épaules.

*frein_serre = 1*

Sous la pression du frein, la roue finit par s’immobiliser.

*frein_serre = 0*

Le drap rouge se coince sous la roue. Elle s’immobilise.

La lavandière tousse, crache de l’eau et se met à pleurer contre la poitrine de Tobin.

« Ouvrez… pitié… »

Ça vient de derrière la grille.

Tobin baisse les yeux vers la femme dans ses bras.

« Vous étiez combien là-dedans ? »

« Toute seule. »

Vous attendez devant la grille jusqu’à ce que l’eau cesse de couler.

La voix ne revient pas.

- Noter les deux mots dans le carnet. → Brumeval, jour 3
- Refermer le carnet. → Brumeval, jour 3

## Les voisins de Tobin

Tobin appelle les gens qui travaillent au jardin.

Deux hommes accourent. L’un prend la corde. L’autre repart avec le fossoyeur.

Vous remontez vers le pont.

Quand vous vous retournez, il y a une femme enveloppée dans un manteau, assise au bord du bassin. Un des hommes s’accroupit pour lui examiner la cheville.

Elle lui repousse la main et essaie de se mettre debout.

Cette fois, ils s’y mettent à trois pour l’en empêcher.

- Revenir sur la place. → Brumeval, jour 3
