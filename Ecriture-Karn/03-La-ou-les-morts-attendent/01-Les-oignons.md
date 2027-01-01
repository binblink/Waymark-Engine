# Là où les morts attendent · Les oignons

[La nuit 17](../02-Les-mensonges-des-vivants/09-Le-fond-du-flacon.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_cinq.json) · [Marrek](../../Les-Cloches-de-Karn/Personnages/Marrek.md)

III.01 à III.03, matin du jour 5. Après la répartition des deux points du chapitre II, les chemins se rejoignent sur la feuille de service. Le sentier mène au [ravin](02-Le-coin-de-laffiche.md).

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

- La laisser vous soigner. → Deux chemins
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

*copie_signalee = 1 et copie_saisie = 0*

« Ses hommes lui ont fait passer un mot hier soir, ajoute Marrek. Il paraît que vous avez copié un ordre du conseil. Il y tient beaucoup. »

*copie_saisie = 1*

« Le doyen a déjà la page que ses hommes vous ont prise, ajoute Marrek. Il veut le reste. »

« Et qui va chercher Colin si vous m’arrêtez ? »

- *ordre_detention = 1* · Montrer la copie à ses hommes. → Deux témoins
- *aide_colin = 1 ou confidence_marrek = 1* · Demander une demi-heure. → Une demi-heure
- *aide_colin = 0 et confidence_marrek = 0* · Défendre votre cause. → Éloquence 12, réussite → Les recherches, échec → Les deux gardes
- Forcer le passage. (Combat non mortel · reddition possible) → Les deux gardes

## Deux témoins

Vous ouvrez le carnet à la page copiée sous l’église.

« Lisez ça tout haut, capitaine. »

Marrek passe le carnet au plus jeune.

« Garder le garçon sous clé. Porter son nom au relevé des disparus. »

Le garde s’arrête.

« La signature aussi », dit Marrek.

« Théobald de Mortemer. »

Vous montrez la feuille de service.

« Deux noms. Deux bols. Demain, si le doyen vous dit que Colin n’a jamais été de la garde, vous signez ? »

Le jeune garde vous rend le carnet. Marrek plie l’ordre d’arrestation et le glisse dans sa poche.

« Vous êtes témoins tous les deux. J’ai reçu cet ordre et je refuse de l’exécuter. »

« Qu’est-ce qu’on dit au doyen ? » demande le jeune.

« Mot pour mot ce que je viens de dire. »

- Prendre le sentier du ravin. → Au bord du ravin

## Une demi-heure

« Laissez-moi une demi-heure, capitaine. »

Il regarde de nouveau le nom de Colin.

*aide_colin = 1*

« La nuit du gué, j’aurais pu le laisser se débrouiller tout seul. »

« J’ai signé le rapport hier, dit Marrek. Votre nom, j’ai pas eu besoin de le lire deux fois. »

*aide_colin = 0*

« Vous m’avez demandé ce qu’ils étaient devenus, les gens derrière la porte que je gardais. »

« Vous m’avez dit que vous en saviez rien. »

« Vous voulez faire la même réponse à sa fille ? »

Le capitaine déplie l’ordre. Il l’éloigne un peu pour mieux voir.

« Vous avez une demi-heure. »

« Et après ? »

« Après, j’aurai terminé de lire mes ordres. »

- Prendre le sentier du ravin. → Au bord du ravin

## Les recherches

« Vous avez deux hommes, capitaine. Vous les envoyez à Karn ? »

« C’est interdit. Vous venez de le lire. »

« Moi, je suis pas de la garde. »

Marrek relit la dernière ligne.

« On va commencer les recherches au village, dit-il à ses hommes. Les granges, les remises, les puits. Par deux. »

Le plus jeune vous désigne du menton.

« Et lui ? »

« Il connaît le chemin. »

- Prendre le sentier du ravin. → Au bord du ravin

## Les deux gardes

*refus_marrek = 1*

« J’ai perdu un homme cette nuit, dit Marrek. C’est pas le jour pour trier mes ordres. »

Il se tourne vers ses hommes.

« Prenez-lui son arme, ordonne le capitaine. Je le veux vivant. »

*chemin_karn = route*

Marrek repose son bol. Les deux gardes descendent les marches. Le plus jeune manque de renverser la soupe de Colin.

« Attention ! » crie le capitaine.

Le garde regarde le bol. Puis il vous regarde.

« C’est pour moi qu’il disait ça, vous croyez ? »

*chemin_karn = foret*

Marrek ramène son cheval sur le bas-côté. Le plus jeune garde avance seul. Son camarade a disparu derrière les sapins.

« Posez votre épée sur la souche. »

*chemin_karn = foret et perception ≥ 6*

Une branche se redresse à votre droite. L’autre garde essaie de vous prendre à revers. Vous pivotez avant qu’il sorte du bois.

- *chemin_karn = route* · Dégainer. (Combat non mortel · reddition possible) → Sur les marches
- *chemin_karn = foret* · Dégainer. (Combat non mortel · reddition possible) → Entre les sapins
- Poser votre épée. → Le loquet

## Sur les marches

*Deux gardes. Initiative normale.*

- Victoire → Le nez
- Reddition obtenue → La solde
- Capture → Le loquet

## Entre les sapins

*Deux gardes. Embuscade déjouée à partir de 6 en Perception.*

- Victoire → Le nez
- Reddition obtenue → La solde
- Capture → Le loquet

## Le nez

Le plus jeune est assis par terre, les deux mains sur le nez. Son camarade cherche son épée. Vous avez le pied dessus.

Marrek s’approche. Vous levez votre lame.

« Écartez-vous », dit-il.

Il passe devant vous et s’accroupit près du blessé.

« Lâche ton nez. Fais voir. »

Vous reculez de quelques pas. Personne ne vous suit.

- Prendre le sentier du ravin. → Au bord du ravin

## La solde

« Vous croyez qu’il va vous payer une pension, le doyen ? »

Le dernier garde baisse sa lame.

« Pour ça, faudrait déjà qu’il nous paie la solde. »

Il aide son camarade à se relever.

« On lui dit qu’on l’a perdu, capitaine ? »

Marrek vous regarde rengainer.

« Attendez au moins qu’il soit parti. »

- Prendre le sentier du ravin. → Au bord du ravin

## Le loquet

*issue_marrek = arrestation et chemin_karn = route*

Vous tendez votre épée au plus jeune. Il la prend à deux mains, comme si elle allait mordre.

*issue_marrek = arrestation et chemin_karn = foret*

Vous posez votre épée sur la souche. Le plus jeune la ramasse à deux mains, comme si elle allait mordre.

Vous redescendez au village entre les deux gardes.

*issue_marrek = combat et chemin_karn = foret*

Vous reprenez connaissance en travers de la selle de Marrek. Jusqu’au village, vous avez tout le loisir de compter les cailloux de l’ancienne route.

*issue_marrek = combat et chemin_karn = route*

Quand vous rouvrez les yeux, les marches du poste sont à hauteur de votre nez.

Au poste, on vous assied sur un banc. Vos affaires s’entassent à côté de vous.

Un homme du conseil arrive en courant.

« Le doyen le veut sous l’église. Tout de suite. »

« Il vous a donné un ordre écrit ? » demande Marrek.

« Je viens de vous le donner. »

« J’ai dû mal voir. Venez, on va lui en demander un. »

Il fait sortir les deux gardes avec le messager. Marrek soulève le loquet de la porte qui donne sur la cour. Il vous regarde une seconde, puis il rejoint les autres.

Vous attendez que leurs pas s’éloignent. Vous reprenez vos affaires et sortez par les écuries.

- Prendre le sentier du ravin. → Au bord du ravin

## Au bord du ravin

Au bord du sentier, une empreinte de pied nu se découpe dans la boue. Une autre la recouvre à moitié.

Vous ouvrez le carnet à la dernière ligne. Sous le nom de Colin, vous ajoutez deux mots.

Sans oignons.

Plus bas, quelqu’un appelle à l’aide.

- Regarder en contrebas. → Le coin de l’affiche
- Suivre les empreintes. → La brèche · *sort_ravin = ignore*
