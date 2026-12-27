# Là où les morts attendent · Les oignons

[La nuit 17](../02-Les-mensonges-des-vivants/09-Le-fond-du-flacon.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_cinq.json) · [Marrek](../../Les-Cloches-de-Karn/Personnages/Marrek.md)

III.01 et III.02, matin du jour 5. Après la répartition des deux points du chapitre II, les chemins se rejoignent sur la feuille de service. L’extrait s’arrête à la lecture de l’ordre, au début de III.03.

## Le papier sous le mortier

Au matin, Ysilde fait du feu. La feuille d’hier soir est toujours sous le mortier. Rien que la date.

« Personne n’a crié cette nuit », dites-vous.

« Vous croyez qu’ils crient tous ? »

Vous comptez les fiches. Seize. Dans votre carnet, vous avez les six noms qui manquent à Éléonore.

« Et si quelqu’un vient vous dire qui c’était ? »

« Je l’écrirai. Si vous le trouvez avant moi, demandez-lui de rentrer. »

*aide_colin = 1*

Elle ouvre sa boîte de remèdes.

« Avant de partir, faites-moi voir vos mains. »

*aide_colin = 0*

Elle ouvre sa boîte de remèdes.

« Si vous passez au poste, dites à Colin de venir me montrer sa main. »

- La laisser me soigner. → Deux chemins
- Partir sans soins. → Deux chemins

## Deux chemins

Sur le seuil, vous ouvrez le carnet à la page de Brumeval.

« Par le bois, vous pouvez suivre les traces d’Aubin, dit Ysilde. Sinon, repassez le gué. L’ancienne route part derrière le poste. »

*repere_aubin = 1*

Vous avez encore le dessin des deux pierres. Avec un peu de chance, la branche que vous avez coincée entre elles y est toujours.

*repere_aubin = 0*

Dans le bois, il faudra repartir du rocher où vous avez perdu sa trace. Au moins, cette fois, vous y verrez clair.

« Et si je trouve Éléonore ? Vous voulez que je lui dise quelque chose ? »

Ysilde regarde derrière vous, vers le chemin.

« Qu’elle vienne me raconter la suite. Je lui ai gardé sa chaise. »

- Reprendre la piste d’Aubin dans la forêt. → À la lisière
- Passer par le poste et prendre l’ancienne route. → Au poste

## Au poste

Vous retraversez le gué. En haut des marches du poste, un garde ouvre la bouche pour vous appeler. Une voix lui coupe la parole.

« Je l’ai vu. »

Marrek est assis sur le seuil. Il a posé une marmite entre ses bottes. Vous le regardez servir deux bols de soupe. Pour le second, il retient les oignons avec le dos de la louche.

« Merci, dites-vous. Moi, les oignons, ça me dérange pas. »

« C’est pas pour vous. »

Il pose le bol à côté de lui.

La louche reste en l’air. Une goutte tombe sur sa botte.

« Vous mangez avec qui ? »

Marrek regarde le bol.

- Demander à voir la feuille de service. → Les oignons

## À la lisière

*repere_aubin = 1*

Vous retrouvez la branche au col. Elle tient toujours entre les deux pierres. Dans la terre humide, deux pieds nus, l’un devant l’autre.

*repere_aubin = 0*

Au pied du rocher, vous retrouvez l’empreinte d’un talon nu. Un peu plus loin, les cinq orteils. Vous suivez la piste jusqu’au col.

À la sortie du bois, deux gardes vous font signe de vous arrêter. Marrek les rejoint par l’ancienne route, à cheval.

« J’ai un homme qui manque à l’appel », dit-il en mettant pied à terre.

« Son nom ? »

Le capitaine regarde ses gardes. Aucun des deux ne répond.

« J’ai servi deux bols de soupe ce matin. Le sien est resté sur les marches du poste. J’ai même pris le temps de lui enlever les oignons. »

- Demander à voir la feuille de service. → Les oignons

## Les oignons

Marrek sort de sa poche un papier plié en quatre.

« C’est moi qui l’ai remplie hier soir. »

Deux noms pour la relève de ce matin. Marrek et Colin.

« Où est Colin ? »

« Colin… »

« L’homme qui monte la garde avec vous. »

« Bien sûr. Colin. »

*chemin_karn = route*

Il ramène le bol sur ses genoux. La soupe a déjà une peau.

*chemin_karn = foret*

Marrek tient toujours la bride de son cheval. La bête lui tire le bras pour atteindre une touffe d’herbe.

« Je sais qu’il déteste les oignons. »

Il relève les yeux.

« Mais je serais incapable de vous dire à quoi il ressemble. »

- Inscrire Colin sous le nom d’Aubin. → La laine jaune

## La laine jaune

Vous remplissez la ligne restée vide cette nuit.

Colin. Garde.

« Il porte une tresse de laine jaune au poignet, dites-vous. Sa fille voulait qu’il la mette sur son casque. »

*aide_colin = 0*

« Il s’est ouvert la main en sortant Aubin de la rivière. Ysilde voulait le revoir ce matin. »

*aide_colin = 1*

« On a sorti Aubin de la rivière ensemble. Colin a fait son rapport chez Ysilde. »

Le capitaine vous reprend la feuille.

« Sa fille, je la connais. C’est moi qui la raccompagne quand elle vient traîner au poste. »

Il passe le pouce sous le nom de Colin.

« Je vais lui dire quoi, moi ? »

- « Dites-lui que je vais chercher son père. » → Le second papier

## Le second papier

Marrek se tourne vers ses hommes.

« Vous avez entendu ? »

Deux gardes acquiescent. Le plus jeune fait un pas pour vous laisser passer.

« Restez où vous êtes », dit le capitaine.

Il vous tend un second papier. Celui-ci porte la signature de Mortemer.

Arrêter le chasseur de primes. Saisir tous les documents en sa possession. Intercepter Éléonore Veyr à son retour.

Tout accès à Karn est interdit à la garde. Risque de contagion.

« Et vous avez reçu ça quand ? » demandez-vous.

« Ce matin. »

« Et qui va le chercher si vous m’arrêtez ? »

- Terminer l’extrait. → Fin de l’extrait
