# Le village qui ne dort plus · Le cimetière

[Depuis la grille](03-Le-marche.md#la-grille) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/cimetiere.json) · [Découpage I.09](../../Les-Cloches-de-Karn/14-Decoupage.md)

La version jouable suit le découpage principal. Tobin montre le relevé même si la grille est fermée. Invoquer Gaspard ne diffuse pas de signalement. Marrek relève Colin le temps de déposer les fleurs. Colin reprend la clé et peut encore donner la leçon. La confidence sur le cordon est mémorisée pour le jour 5. Son effet au poste reste à jouer.

Les passages en italique indiquent les variantes. Pour tester les deux sources des dates dans Godot, lancer **Tester_Karn** avec **F6** et sélectionner l’une des deux entrées de Tobin.

## La consigne

Colin passe les tiges de bruyère entre deux barreaux pour avoir les mains libres.

« Vous pouvez m’expliquer pourquoi vous gardez un cimetière ? » demandez-vous.

« Une tombe s’est effondrée hier soir. Tobin, le fossoyeur, est descendu voir les dégâts. Il a fait prévenir le capitaine. Depuis, j’ai ordre de laisser entrer que Tobin. »

« À cause du terrain ? »

Colin regarde par-dessus son épaule. Au bout de l’allée, un vieil homme enfonce sa pelle dans un tas de terre.

« Si c’était le terrain, on aurait mis une corde. »

- « Vous empêchez les gens d’entrer ou de sortir ? » → Les deux
- Demander à entrer. → Demander à entrer
- Rebrousser chemin. → Sur le chemin

## Les deux

Colin ouvre la bouche, hésite, puis jette un coup d’œil inquiet aux tombes.

« Les deux, depuis hier soir. »

Vous attendez qu’il sourie.

« Vous avez demandé ce que ça voulait dire ? »

« Oui. Le gars d’avant a demandé hier soir s’il pouvait laisser sortir le fossoyeur. Le capitaine a mis un bon moment à répondre. »

« Et alors ? »

« Tobin, oui. »

- Demander à entrer. → Demander à entrer
- En rester là. → Sur le chemin

## Demander à entrer

« Colin, je cherche une jeune femme qui a disparu. J’aimerais voir ce que votre fossoyeur a trouvé. »

« Vous croyez qu’elle est là-dessous ? »

« J’espère que non. »

Colin se penche pour mieux voir le fond de l’allée. Le vieux vient de poser sa pelle en travers d’une brouette.

« Il va sortir. Vous pourrez lui parler ici. Si je vous ouvre, il va falloir que j’explique au capitaine pourquoi vous et pas la dame aux fleurs. »

- « Je travaille pour Gaspard Veyr. » → Entre les tombes
- Proposer une visite sous escorte. *eloquence 12* → Entre les tombes ou Sur le chemin
- Insister autrement ou renoncer. → La clé

## La clé

Colin retire la clé de la serrure. Il la garde à la main.

« Écoutez, j’ai promis à ma fille de rentrer avant la nuit. Si le capitaine me colle une deuxième garde, c’est vous qui irez lui expliquer. »

La tresse jaune dépasse de sa manche. Il la rentre du bout du pouce.

Derrière la grille, la roue de la brouette se met à grincer. Tobin a chargé sa pelle et son manteau. Il sera là dans une minute.

- « Vous risqueriez votre peau pour des morts ? » *force 15* → Entre les tombes ou Sur le chemin
- Glisser cinq couronnes à Colin. → Entre les tombes *(couronnes ≥ 5)*
- Attendre le fossoyeur dehors. → Sur le chemin

## Sur le chemin

*acces_tobin = rue*

Vous faites quelques pas sur le chemin. Derrière vous, une voix s’élève.

« Colin, si tu pouvais m’ouvrir pendant que j’ai encore l’âge de pousser ça. »

Le garde déverrouille la grille. Le vieux fait passer sa brouette de travers pour éviter l’ornière du seuil.

« Tobin ? » appelez-vous.

Il pose les brancards.

« Si c’est pour une place à l’ombre, j’ai plus rien. »

*acces_tobin = refus*

Colin empoche la clé.

« Vous savez ce qu’elle m’a demandé, la première fois, la dame aux fleurs ? Si elle pouvait venir à l’aube, quand il n’y aurait personne pour la voir. Je lui ai dit non. »

Il vous regarde bien en face.

« Alors vous aussi, c’est non. »

Un grincement vous fait tourner la tête. Le fossoyeur arrive avec sa brouette. Vous vous écartez pour le laisser passer.

Colin referme la grille. Vous aidez Tobin à ranger sa brouette sur le côté du chemin.

« Qu’est-ce que vous avez trouvé hier soir ? »

« Un cercueil ouvert. J’ai passé la lanterne dedans. Pas un os. Alors j’en ai ouvert deux autres dans la même rangée. Pareil. »

« Vous avez les noms ? »

Tobin sort de son bonnet une feuille pliée en deux.

« Les noms, les dates et le prix des réparations. Tenez-moi ça par le coin sec. »

→ Les dates

## Entre les tombes

*acces_tobin = mandat*

Vous repliez le haut du contrat pour cacher le nom d’Éléonore. Vous ne lui montrez que celui de votre employeur. Colin le lit deux fois.

« Veyr ? Vous auriez pu commencer par là. »

Il tourne la clé et appelle le fossoyeur.

« Tobin ! Quelqu’un pour la famille Veyr. »

Au bout de l’allée, le vieux abandonne sa brouette.

« Ah, quand même ! »

Vous rangez le contrat. Vous auriez bien aimé savoir ce que les Veyr viennent faire ici avant de vous annoncer en leur nom.

*acces_tobin = escorte_tobin*

« Si quelqu’un a profité de la nuit pour enterrer une fille ici, on a tous les deux intérêt à le savoir. Faites-moi accompagner par Tobin. Je ne le quitte pas d’une semelle. »

Colin réfléchit, puis appelle le vieux.

« Tu veux bien prendre ce monsieur avec toi ? Il cherche une disparue. »

Le fossoyeur vous regarde des pieds à la tête.

« Il peut pousser une brouette ? »

Colin ouvre la grille.

« Tu lui demanderas toi-même. »

*acces_tobin = menace*

« Vous comptez me tuer ? » demande Colin.

« Je compte passer. À vous de voir si ça vaut la peine de vous mettre au milieu. »

Il regarde votre main, puis la sienne. La clé lui a laissé une marque rouge dans la paume.

Il ouvre la grille juste assez pour vous laisser passer.

« Tobin ! Garde un œil sur celui-là. »

Le vieux se redresse à votre approche. Il attend que Colin ait refermé.

*acces_tobin = argent*

Vous tendez la main. Colin baisse les yeux sur les cinq pièces.

« Ça fait combien de gardes, ça ? » demandez-vous.

« Plus que j’ai envie d’en faire. »

Il prend l’argent et ouvre la grille.

« Si le capitaine vous demande, vous êtes venu aider Tobin à remonter un couvercle. »

Il appelle le fossoyeur. Le vieux vous fait signe d’approcher.

« Ça tombe bien, dit Colin. Il a vraiment besoin d’aide. »

« Faites le tour par là », vous dit Tobin.

Une partie de l’allée a glissé dans une fosse. Trois couvercles sont alignés contre le mur.

« Lequel a cédé hier soir ? » demandez-vous.

« Celui du fond. Quand j’ai vu qu’il y avait pas de corps, j’ai vérifié les deux d’à côté. Pas un os dans les trois. »

Tobin vous tend sa pelle.

« Pour dégager les inscriptions. Avec la main, vous allez vous couper. »

→ Les dates

## Les dates

*grille_ouverte = 1*

Vous grattez la boue avec le bout du manche. Sur la plus vieille des trois pierres, il faut s’y reprendre à deux fois.

*grille_ouverte = 0*

Vous étalez le relevé sur la pelle, en travers de la brouette. Tobin vous indique les trois lignes qui vous intéressent.

Vous recopiez les dates dans votre carnet. Les premières funérailles ont eu lieu il y a quatre-vingt-un ans. Les suivantes, il y a cinquante-quatre ans. Les dernières, il y a vingt-sept ans.

Vous relisez le dernier nom.

« Constance Veyr, épouse aimée et mère dévouée. »

« Vous la connaissiez ? » demandez-vous.

« Assez pour qu’on me demande de porter son cercueil », dit Tobin.

- Comparer les trois dates. → Le porteur
- Garder les dates pour plus tard. → Le porteur

## Le porteur

*cycle_releve = 1*

Vous faites les deux soustractions dans la marge. Vingt-sept ans entre les deux premiers enterrements. Encore vingt-sept jusqu’à celui de Constance.

*cycle_releve = 0*

Vous soulignez le nom de Constance. Voilà une question à poser à Gaspard quand il vous demandera où en sont vos recherches.

« Vous l’avez vue dans le cercueil ? » demandez-vous.

Tobin fronce les sourcils.

« J’ai dit que j’avais porté le cercueil. Pour ce qu’il y avait dedans, on m’a pas demandé mon avis. Le couvercle était déjà cloué quand on est arrivés, les trois autres et moi. »

*On peut toujours demander le poids du cercueil. Si le chasseur a déjà vu le clocher, les boutons indiquent qu’il faut choisir entre la corde et la quatrième tombe. Quand il ne reste que le départ, une flèche mène à Marrek.*

- « Il vous a paru léger ? » → Le poids du cercueil
- « Vous en avez ouvert d’autres ? » → La quatrième tombe
- Parler du clocher vide. → La corde *(vu_parvis = 1 et corde_tobin = 0)*
- Prendre congé de Tobin. → La relève de Marrek

## La quatrième tombe

« Une seule, reconnaît Tobin. Pour être sûr. »

« Et la quatrième ? »

« Parfaitement occupée. J’ai présenté mes excuses. »

Il ramasse un clou rouillé sur sa manche.

« Celle-là, j’ai pu la refermer tout de suite. Pour les trois autres, le capitaine veut que j’attende le prêtre. »

« Il est au courant ? »

« Je lui ai envoyé un gamin ce matin. Le petit est revenu avec du linge pour couvrir les fosses. J’attends toujours le prêtre. »

- « Le cercueil de Constance était léger ? » → Le poids du cercueil *(lest_connu = 0)*
- Prendre congé de Tobin. → La relève de Marrek

## Le poids du cercueil

« Monsieur, avec tout le respect que je dois aux défunts, cette femme pesait son poids. »

Tobin se masse l’épaule.

« Il a fallu s’arrêter à mi-chemin pour changer de côté. Et maintenant je sais pourquoi. »

« Pourquoi ? »

« Des pierres. Deux rangées bien calées avec de la paille. Dans les trois cercueils. »

« Vous êtes sûr qu’elles y étaient déjà le jour de l’enterrement ? »

« Je peux vous dire une chose. Si on les a mises après, j’aimerais savoir ce que j’ai porté ce jour-là. »

- « Vous en avez ouvert d’autres ? » → La quatrième tombe *(quatrieme_tombe = 0 et corde_tobin = 0)*
- Parler du clocher vide. → La corde *(vu_parvis = 1, quatrieme_tombe = 0 et corde_tobin = 0)*
- Prendre congé de Tobin. → La relève de Marrek

## La relève de Marrek

*grille_ouverte = 1*

Vous rendez sa pelle à Tobin. Il vous raccompagne jusqu’à la grille. Colin vous laisse sortir.

*grille_ouverte = 0*

Vous rendez son relevé à Tobin. Il coince sa feuille dans son bonnet et repart en poussant sa brouette.

Un homme en uniforme monte du poste. Colin se redresse.

« Capitaine Marrek. Je peux vous demander de me remplacer une minute ? J’ai des fleurs à déposer. »

Colin ouvre la grille, passe la clé au capitaine et emporte la bruyère.

« Vous avez servi où ? » vous demande Marrek.

« Qu’est-ce qui vous fait dire que j’ai servi ? »

« Vous vous êtes mis au garde-à-vous en même temps que lui. »

- Lui parler du cordon de quarantaine. → Le cordon
- Garder votre passé pour vous. → Le silence

## Le cordon

« Il y a quinze ans, j’ai gardé une porte. Une ville en quarantaine. »

« Combien de temps ? » demande Marrek.

« Assez pour connaître par leur prénom tous ceux qui venaient me demander de les laisser sortir. »

Marrek tourne la clé entre ses doigts.

« Et vous aviez quoi comme consigne ? »

« Personne ne sort. »

Un peu plus loin, Colin s’accroupit devant la deuxième tombe. Il retire le papier qui entoure les fleurs.

« Vous savez ce qu’ils sont devenus ? » demande le capitaine.

« Non. »

Marrek attend un moment. Quand Colin revient, il lui rend la clé sans vous poser d’autre question.

- Comparer les dates avec celle du démontage. → [La même année](05-Un-livre-rendu.md#la-même-année) *(après l’entretien avec Aldren)*
- Redescendre au marché. → La carte

## Le silence

« Si je vous donne le nom de mon régiment, vous allez me demander celui de mon capitaine. Et si vous le connaissez, on en a pour la matinée. »

« Je vous ai demandé où, dit Marrek. »

Vous ne répondez pas.

De l’autre côté de la grille, Colin s’accroupit devant la deuxième tombe. Il retire le papier qui entoure les fleurs.

Marrek le regarde faire.

« Il aurait pu les poser comme ça. »

Colin revient chercher la clé. En passant devant vous, il glisse le papier mouillé dans sa poche.

- Comparer les dates avec celle du démontage. → [La même année](05-Un-livre-rendu.md#la-même-année) *(après l’entretien avec Aldren)*
- Redescendre au marché. → La carte

## La corde

« J’ai vu le clocher en montant à l’église. Vous savez ce qu’ils ont fait de la cloche ? »

« Faudra demander au frère Aldren, dit Tobin. Tout ce que j’ai pu récupérer, moi, c’est la corde. »

« Vous étiez là quand ils ont descendu la cloche ? »

« La corde, je l’ai rachetée le mois dernier. Un marchand de reliques. Le vendeur m’a juré sur sa tête qu’elle était unique. »

« Vous l’avez toujours ? »

« La corde, oui. Pour sa tête, demandez aux six autres acheteurs. »

« Vous vous en servez ? » demandez-vous.

« Bien sûr. Je m’en sers pour descendre les cercueils. »

Il vous montre ses paumes.

« Avant, j’avais une corde trop fine qui me coupait les mains. Celle-là, on peut s’y mettre à quatre. Il m’a eu sur la relique, mais sur la corde, c’est moi qui ai fait une affaire. »

- « Le cercueil de Constance était léger ? » → Le poids du cercueil *(lest_connu = 0)*
- Prendre congé de Tobin. → La relève de Marrek
