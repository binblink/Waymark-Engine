# Les mensonges des vivants · Les comptes des Veyr

[Passage précédent](06-Avant-les-grilles.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/manoir.json) · [Découpage](../../Les-Cloches-de-Karn/14-Decoupage.md)

II.10, jour 4. Depuis les grilles, entrer par le salon ou chercher la porte des caisses. Les six voies donnent le même registre.

## La porte des caisses

« Si le clerc est parti, je reviendrai. »

Vous redescendez la rue. Au premier jardin, vous tournez derrière le mur du domaine.

Une porte à deux battants donne sur une cour. Deux porteurs en sortent avec une caisse de livres. Le second retient la porte du talon pour laisser passer son chien.

Vous avez le temps d’entrer.

Dans la cour, une porte donne sur un escalier. L’autre porte une étiquette à hauteur d’homme.

Archives. Rien à vendre.

Au-dessus de vous, quelqu’un ouvre une boîte à musique. L’air s’arrête au milieu d’une phrase.

- Entrer dans les archives. → Les rayons
- Revenir à la grille et vous faire annoncer. → Le couvercle

## Les rayons

Les rayons sont numérotés. Sur la table, un inventaire est ouvert à la lettre K.

Karn. Biens confisqués. Livre des foyers et des réserves. Rayon douze.

Voilà vos comptes.

Vous trouvez le volume à plat sous une pile de cahiers. Vous soulevez la couverture. Pour chaque rue, le nom des habitants et ce qu’ils possédaient, jusqu’au dernier drap.

Un trousseau de clés tinte dans la cour. Il faut dégager le livre sans faire tomber le reste.

- Dégager le registre. → agilite 12 · réussite, Le livre sous le bras · échec, Les clés
- Laisser les livres et demander audience. → Le couvercle

## Le livre sous le bras

Le dernier cahier glisse. Vous le rattrapez du menton.

À travers la vitre, vous voyez le garde se baisser pour gratter le chien derrière l’oreille. Il lui parle comme à un enfant.

Vous coincez le registre sous votre manteau et ressortez par la cour derrière les porteurs.

Au coin du jardin, vous vous retournez.

Le chien est derrière vous.

« Non. »

À votre grand soulagement, ça suffit.

- Rejoindre la rue. → Les mêmes égards

## Les clés

La pile bascule. Les cahiers s’ouvrent en éventail aux pieds d’un homme en livrée.

« Je vous laisse ramasser », dit-il.

Il a une main sur la garde de son épée. Vous lâchez le livre et ramassez les cahiers.

« Maintenant, on va voir monsieur Veyr. »

La porte de la cour est encore ouverte.

- Le suivre chez Gaspard. → Le couvercle
- Négocier votre sortie. → eloquence 12 · réussite, Le seuil · échec, La dernière sommation
- Forcer le passage. (Combat · dialogue possible · fuite sans le livre) → Le garde des Veyr

## La dernière sommation

« Si vous me laissez sortir, personne ne saura que la porte était ouverte. »

« Ma femme le saura. »

« Vous comptez lui raconter ? »

Il désigne la fenêtre d’en face. Une femme en tablier vous regarde, les bras croisés.

« Elle m’a envoyé vous chercher. »

- Vous rendre. → Le couvercle
- Dégainer. (Combat · dialogue possible · fuite sans le livre) → Le garde des Veyr

## Le seuil

Vous montrez vos mains vides.

« Vous pouvez expliquer à votre patron pourquoi ses livres sont par terre. Ou je range tout et vous refermez à clé derrière moi. »

Le garde regarde la pile.

« Par ordre alphabétique. »

Quand vous passez enfin la porte de la cour, il vérifie sous votre manteau.

Il n’y a rien.

- Quitter le domaine. → Les mêmes égards

## À la porte

*epouse_vue = 0*

Le garde jette un coup d’œil à la fenêtre d’en face. Une femme en tablier vous regarde, les bras croisés.

« C’est ma femme, dit-il. Si je vous laisse filer, je vais en entendre parler. »

*epouse_vue = 1*

« Votre femme regarde toujours ? »

« Oui. »

« Alors mettez-moi dehors. Fort. »

Vous rengainez tous les deux. Il vous empoigne par le col, vous fait traverser la cour et vous pousse dans la rue.

« Et qu’on vous revoie plus ! »

Il vous époussette l’épaule avant de refermer la porte.

- Longer le mur du jardin. → Les mêmes égards

## Sous la table

L’épée du garde glisse sous la table. Vous tendez la main vers le registre.

« Par ici ! » crie le garde.

Deux hommes accourent. Vous avez juste le temps de passer la porte avant qu’ils vous coupent la route.

Vous traversez la cour entre les caisses et filez à travers le jardin. Le livre est resté sur la table.

- Regagner la rue. → Les mêmes égards

## Dans la cour

Vous poussez le battant de la cour et filez entre les caisses. Les porteurs s’écartent à temps.

Derrière vous, quelqu’un réclame les clés.

À l’autre bout du jardin, vous vous arrêtez pour reprendre haleine. Vous êtes dehors. Le livre est resté sur la table.

- Regagner la rue. → Les mêmes égards

## Le tapis

Quand vous rouvrez les yeux, vous êtes sur un tapis qui vaut probablement plus cher que votre cheval.

« Il saigne encore ? » demande une voix.

« Un peu. »

« Alors enlevez le tapis. »

Deux mains vous aident à vous relever. Le garde vous conduit jusqu’au salon.

- Entrer. → Le couvercle

## Le garde des Veyr

*Combat.*

- Persuader → À la porte
- Victoire → Sous la table
- Fuite → Dans la cour
- Défaite → Le tapis

## Le couvercle

Avant même d’entrer, vous entendez quelques notes. L’air recommence, un peu plus lentement.

Gaspard vous voit. Il rabat le couvercle d’une petite boîte posée sur ses genoux.

*arrete_veyr = 1*

« On l’a trouvé dans les archives, monsieur. »

« J’avais pourtant pris la peine de lui donner mon adresse. Laissez-nous. »

Le garde referme la porte.

« Vous l’avez retrouvée ? »

« Pas encore. Je voudrais voir ce qu’elle a lu ici sur Karn. »

« Elle a lu tout ce que j’ai acheté en vingt-sept ans. Vous avez combien de temps ? »

« Jusqu’à ce soir. »

Il prend une clé sur la cheminée.

« Alors on va commencer par le tiroir qu’elle a forcé. »

- Le suivre dans la bibliothèque. → La fièvre

## La fièvre

Dans la bibliothèque, la clé tourne dans le vide. En dessous de la serrure, le bois a éclaté.

Gaspard sort une page de son journal du tiroir. Du bout de l’index, il vous montre la date. Vingt-sept ans plus tôt.

« C’est ce que j’ai écrit le soir où j’ai laissé ma femme au clocher. Lisez la dernière ligne. »

Constance a demandé à garder une mèche de cheveux de la petite.

« J’ai dit à ma fille que sa mère était morte de fièvre. Elle avait un an. »

« Et quand elle a lu ça ? »

« Elle est venue me demander si sa mère avait eu la mèche. »

« Vous l’avez fait ? »

« Oui. »

Il replie la page.

« Elle m’a dit merci. Ça, je m’y attendais pas. »

- Parler de la tombe de Constance. → Ce que Constance garde

## Ce que Constance garde

*grille_ouverte = 1*

« J’ai vu sa tombe. Il n’y a personne dedans. »

*grille_ouverte = 0*

« Tobin m’a montré le relevé. Il n’y avait pas de corps dans le cercueil de Constance. »

« Je sais. J’étais au premier rang. »

« Et au clocher, qu’est-ce qu’elle fait ? »

« Elle garde les morts de Karn, dit Gaspard. Leurs noms, leurs souvenirs. Tant qu’elle les tient, ils nous laissent tranquilles. »

« Et quand elle n’y arrive plus ? »

« Vous avez vu ce qui se passe au village. »

Il ouvre le tiroir du dessous.

Vingt-sept lettres, toutes adressées à la même femme.

Aucune n’est cachetée.

→ Les anniversaires

## Les anniversaires

« J’en écris une à chacun de ses anniversaires. »

*rencontre_garcon = 1*

« Le garçon m’a dit qu’il avait refusé de prendre sa place. »

Gaspard acquiesce.

*rencontre_garcon = 0*

« Le fils de la couturière devait prendre sa place, reprend Gaspard. Il a refusé. »

« Votre fille l’avait prévenu ? »

« Oui. Et elle est partie avant que le conseil découvre qui lui avait parlé. »

- Laisser les questions de côté et écouter Gaspard. → Le deuxième refrain
- « Et vous, vous avez essayé quoi ? » → Ce qui reste à vendre

## Le deuxième refrain

Vous tirez une chaise. Gaspard reste un moment avec la boîte sur les genoux.

« Je la lui ai offerte le jour où notre fille est née. Constance chantait par-dessus. Toujours trop vite. Elle arrivait au deuxième refrain et le mécanisme était encore au premier. »

Il ouvre la boîte et remonte la clé d’un demi-tour.

« Si vous la retrouvez… Faites-lui écouter ceci. »

Vous prenez la boîte. Il ne la lâche pas tout de suite.

« Je ne sais pas si elle se souvient encore de moi. »

Il détourne le regard.

« Mais peut-être qu’elle se souvient de cette chanson. »

- Ranger la boîte avec précaution. → Ce qui reste à vendre

## Ce qui reste à vendre

Sur chaque caisse de livres à vendre, un prix à la craie.

« Combien vous a coûté l’homme qui parlait aux morts ? » demandez-vous.

« Deux moulins. »

« Et il leur parlait vraiment ? »

« Sans arrêt. C’est eux qui répondaient pas. »

Gaspard s’assoit sur une caisse.

« Des hommes, des livres, des voyages… J’ai tout essayé pour la sortir de là. »

« Et si quelqu’un prend sa place ? »

« Ma fille a trouvé le relevé d’Aldren dans mes notes. Sur les dix qui l’ont précédée, sept sont morts au moment de passer la charge. Les trois autres, il a fallu s’en occuper jusqu’à leur dernier jour. »

Il frotte la craie sur son pantalon.

« C’est trois de plus que rien. »

- « Pourquoi ne pas prendre sa place ? » → La réponse
- Demander comment Constance a été choisie. → Deux tirages

## La réponse

« Depuis le refus du garçon, vous auriez pu prendre sa place. »

« Oui. »

« Pourquoi vous ne l’avez pas fait ? »

« Si le transfert la tue ? Si le conseil vient chercher ma fille pendant que je suis là-haut ? »

Vous attendez.

Il se lève et va fermer la porte de la bibliothèque.

« Parce que j’ai eu peur. »

Il reste près de la porte.

« Éléonore m’a posé la même question. Je lui ai fait une réponse beaucoup plus longue. »

- Revenir au tirage de Constance. → Deux tirages

## Deux tirages

« La première fois, c’est Ysilde qui a été tirée au sort. Dix-neuf ans. Plus de famille. Constance a découvert que le conseil s’était arrangé pour que ce soit elle. »

« Et votre femme les a dénoncés ? »

« Elle leur en a laissé le choix. Recommencer ou la laisser raconter ça sur la place. »

Il regarde la porte.

« Ils ont recommencé. Cette fois, son nom est sorti. »

« Celui de Constance ? »

« Je lui ai proposé d’acheter un troisième tirage. Elle m’a demandé quel nom je voulais mettre dans l’urne. »

« Vous lui avez dit quoi ? »

« Rien. J’étais bien content qu’elle ne sache pas à qui je pensais. »

- Lui parler du conseil. → Une piste à vendre

## Une piste à vendre

« Vous pensez qu’Éléonore est à Karn ? » demandez-vous.

« Oui. »

« Alors pourquoi m’envoyer la chercher au lieu de m’y conduire ? »

« Parce que si j’y vais, les hommes du conseil n’auront qu’à me suivre. »

Gaspard se tourne vers vous.

« Et vous ? Le soir de votre arrivée, vous étiez près du feu avec Mortemer. »

*mortemer_informe = 0*

« Je lui ai pas donné son nom. »

« Pourquoi ? »

*mortemer_informe = 1*

« Je lui ai dit que je cherchais votre fille. À l’époque, vous aviez oublié de me dire que c’était de lui qu’il fallait se méfier. »

- *mortemer_informe = 0* « Je ne donne pas une piste à un inconnu. » → La discrétion
- *rencontre_garcon = 1 ou ordre_detention = 1* Lui parler du garçon et de sa détention. → Ce que le conseil appelle un honneur
- Demander les comptes de Karn. → Les biens confisqués

## La discrétion

« Et si c’est moi qui vous demande où elle se cache ? » dit Gaspard.

« Je demanderai d’abord à votre fille si elle veut que je vous le dise. »

Il vous regarde un instant.

« Même si ça vous coûte le reste de la prime ? »

« Oui. »

Il sort de sa poche un portefeuille usé.

« Pour une fois, j’ai peut-être engagé la bonne personne. »

Il déplie un morceau de papier jauni.

- Lire le papier. → Tous les billets

## Ce que le conseil appelle un honneur

*ordre_detention = 1*

Vous lui montrez la copie de l’ordre de Mortemer.

« Il devait figurer sur la liste des disparus alors qu’on le gardait sous clé. »

*ordre_detention = 0 et rencontre_garcon = 1*

Vous racontez à Gaspard comment Mortemer a fait enfermer le garçon sous l’église.

*rencontre_garcon = 1*

« Aldren lui lisait les noms tous les matins. Vous savez ce qu’il m’a demandé ? Combien de gens il devait laisser mourir pour avoir le droit de vivre. »

Gaspard se lève si vite que la caisse bascule.

« Le secrétaire du conseil, dit-il. Il gardait les brouillons de tout ce qu’on lui donnait à recopier. »

« Même les ordres de Mortemer ? »

Gaspard tire un vieux papier de son portefeuille.

« Surtout ceux-là. »

- Lire le brouillon. → Tous les billets

## Tous les billets

Pour le second tirage. Constance Veyr sur tous les billets. Plier deux fois, écriture à l’intérieur.

« C’est la main de Théobald, dit Gaspard. C’est lui qui tenait l’urne. »

« Depuis quand vous avez ça ? »

« Depuis mon retour de Karn. »

« Et vous l’avez gardé dans votre poche pendant vingt-sept ans ? »

« Si je parlais, je perdais les archives. Et qui allait protéger ma fille ? »

Vous lui rendez le papier.

« Ceux qui viennent de faire tirer le fils de la couturière, apparemment. »

- Demander à voir les comptes de Karn. → Les biens confisqués

## Les biens confisqués

*arrete_veyr = 0*

« Les comptes de Karn ? C’est dans les archives. Vous cherchez quoi ? »

« Les noms. »

Gaspard vous conduit dans les archives, jusqu’au rayon douze. Il déplace une pile de cahiers et tire un grand livre.

*arrete_veyr = 1*

« Les comptes de Karn ? C’est dans les archives. »

« Rayon douze. J’y étais presque. »

Gaspard vous regarde.

« Cette fois, laissez-moi faire. »

De retour aux archives, il déplace la pile de cahiers et tire le grand livre.

Biens confisqués.

« Mes ancêtres ont recopié le recensement de Karn. Ils voulaient savoir qui pouvait encore réclamer quoi. »

Rue par rue, chaque foyer. Même les enfants. Même ceux qui n’avaient rien. Au bas de la dernière page, le total.

Mille huit cent quarante-deux.

« Je vais avoir besoin de ce livre. »

Gaspard referme la couverture.

« Il y a de quoi ruiner ma famille là-dedans. »

- Obtenir le registre. → Le prix d’un nom

## Le prix d’un nom

*offres_reprises = 0*

Gaspard garde les mains à plat sur le livre.

« Il n’y a pas que des maisons là-dedans. Il y a les terres, les troupeaux. Et sur la droite, le nom de ceux qui ont tout pris. »

« Votre nom ? »

Il ouvre le livre à la première page et vous montre la colonne de droite.

« Le premier de la liste. »

*offres_reprises = 1*

Gaspard attend, une main sur le registre.

Sous son pouce, vous distinguez encore les premières lettres de son nom.

Vous avez besoin de la colonne de gauche. Lui donnerait cher pour que personne ne lise celle de droite.

- *confiance_gaspard = 1* Lui rappeler sa confiance. → La remise
- *ordre_detention = 1 et seconde_fraude = 1* Invoquer l’ordre de Mortemer. → La remise
- *ordre_detention = 1 et seconde_fraude = 0* Montrer la copie de l’ordre. → Deux ordres
- *persuasion_ratee = 0 ou menace_ratee = 0* Le convaincre ou l’intimider. → La main sur le livre
- Proposer un échange. → Le solde
- Partir sans le livre. → La dernière occasion

## Le refus

« Non. »

Gaspard repousse le registre au fond de la table.

« Vous n’avez pas encore retrouvé ma fille. Et vous voulez que je vous confie de quoi déposséder la moitié des gens qui vivent ici. »

Il se rassoit.

« Vous avez autre chose à me proposer ? »

- Revoir les possibilités. → Le prix d’un nom

## Le solde

« Il vous reste cent cinquante couronnes à me verser quand je vous ramènerai Éléonore. Gardez-les. »

Gaspard vous regarde puis regarde le livre.

« Et ma fille ? »

« Je continue à la chercher. »

« Vous me signez ça ? »

Vous prenez sa plume et écrivez deux lignes sous les termes du contrat. Il reste à mettre votre nom.

- Signer en échange du registre. (Renoncer aux 150 couronnes à venir) → La remise
- Barrer les deux lignes et réfléchir. → Le prix d’un nom

## La remise

*voie_registre = confiance*

« Vous m’avez fait confiance pour votre fille. »

« C’est justement à elle que je pense », dit Gaspard.

*voie_registre = preuve*

« Vous voulez laisser ces papiers ici jusqu’à ce que Mortemer fasse de vous un disparu ? »

Gaspard retire ses mains.

*voie_registre = persuasion*

« Si je me trompe, je vous le rapporte. Si j’ai raison, c’est votre fille qui vous le rapportera. »

Il finit par acquiescer.

*voie_registre = intimidation*

Vous tirez le livre vers vous. Gaspard résiste. La table glisse sur les dalles.

« Continuez, dites-vous. La porte va finir par s’ouvrir. »

Il lâche prise.

*voie_registre = negociation*

Vous signez. Gaspard sable l’encre et vous rend le contrat.

« Si vous saviez combien j’aurais payé pour qu’elle rentre. »

Il vous donne une toile cirée pour envelopper le registre.

« Il prend l’eau par la tranche. »

Vous faites deux tours de ficelle autour du paquet. Gaspard vérifie le nœud avant de vous laisser partir.

- Quitter le manoir. → Les mêmes égards

## La dernière occasion

Gaspard soulève la pile de cahiers. D’ici quelques secondes, les noms retourneront sous la poussière.

Vous pourriez en retenir deux ou trois. Peut-être dix, en vous appliquant.

Il y en a mille huit cent quarante-deux.

- Faire une dernière offre. → Le prix d’un nom
- Quitter le manoir sans le registre. (Vous ne pourrez plus restituer tous les noms.) → Les mêmes égards

## Deux ordres

Vous ouvrez le carnet à la copie de l’ordre de Mortemer.

« Le fils de la couturière. Disparu sur le papier. Enfermé sous l’église en attendant qu’il cède. »

Gaspard lit deux fois la dernière ligne. Puis il tire de son portefeuille une feuille jaunie.

« Il y a vingt-sept ans, son secrétaire a gardé le brouillon de celui-ci. »

Pour le second tirage. Constance Veyr sur tous les billets. Plier deux fois, écriture à l’intérieur.

« Vous le saviez ? »

« Je l’ai appris à mon retour de Karn. Si j’avais parlé, on m’aurait fermé les archives. Et il me restait une fille à protéger. »

Il range le papier.

« Voyez comme j’ai réussi. »

- Revenir au registre. → La remise

## La main sur le livre

Vous posez la main sur le registre.

« Qui d’autre a une clé de cette pièce ? »

« Le clerc du conseil. Pourquoi ? »

« Parce qu’il est parti bien vite ce matin. »

Gaspard regarde la porte des archives.

« Vous avez l’intention de me prendre ce livre ? »

Il n’a pas lâché la couverture.

- *persuasion_ratee = 0* Le convaincre. → eloquence 12 · réussite, La remise · échec, Le refus
- *menace_ratee = 0* L’intimider. → force 15 · réussite, La remise · échec, Le refus
- Retirer la main. → Le prix d’un nom
