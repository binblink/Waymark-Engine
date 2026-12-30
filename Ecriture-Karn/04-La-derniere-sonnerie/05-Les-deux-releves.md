# La dernière sonnerie · Les deux relèves

[Scènes jouables](../../Waymark-Engine-main/story/scenes/fins.json) · [Découpage](../../Les-Cloches-de-Karn/14-Decoupage.md#iv--la-dernière-sonnerie) · [Promesses et fins](../../Les-Cloches-de-Karn/15-Promesses-et-fins.md)

## La question

Le garçon a rentré la tête dans les épaules. Il est tout de même un peu plus grand que vous.

Vous le regardez dans les yeux.

*registre = 1 et fiole_ysilde = 1*

« Vous avez entendu ce qu’on peut faire avec le livre. »

« J’ai surtout entendu ce qui se passe si ça rate. »

*sauf si registre = 1 et fiole_ysilde = 1*

« Il nous manque de quoi délivrer les morts. »

« J’ai entendu. »

« Et si vous refusez, je peux prendre sa place. »

« Vous le feriez ? »

Vous regardez les poignets de Constance.

« J’en sais rien. »

Il vous laisse le temps de relever les yeux.

« Bon. Posez votre question. »

- « Accepteriez-vous de la relever ? » → Un instant seul
- « Non. Je ne vous demanderai pas ça. » → [Le maillon](03-Ce-qui-manque.md#le-maillon)

## Un instant seul

« J’aimerais rester un moment avec elle. »

Aldren vous précède dans l’escalier. Éléonore descend la dernière. Elle laisse sa main sur la poutre jusqu’à ce qu’elle ne puisse plus l’atteindre.

En haut, le garçon dit quelque chose à Constance. Vous entendez très bien la réponse.

« Je ne sais pas. Il faudrait demander à ma fille. »

Au bout d’un moment, deux bottes apparaissent sur la marche au-dessus de vous.

« Vous lui avez demandé quoi ? » dit Éléonore.

« Si quelqu’un avait prévenu sa mère, à elle. »

Il s’assied.

« Vous irez voir la mienne ? Vous lui direz où je suis ? »

Vous allez répondre. Il lève la main.

« Et vous lui direz aussi qui m’a demandé de rester ici ? »

- « Oui. Je lui dirai que c’était moi. » → Les manches · *S’il accepte, il restera ici vingt-sept ans. · fin_karn = gardien, parole_couturiere = 1*
- « Ça, je ne peux pas vous le promettre. » → La gourde · *refus_garcon = 1*

## La gourde

Le garçon retire son pied pour vous laisser passer.

« Alors non. »

Aldren fait un pas vers lui.

« Il a répondu, dites-vous. »

« J’allais simplement lui demander s’il voulait un peu d’eau. »

Le garçon prend la gourde. Il boit une première gorgée, s’arrête, boit tout le reste.

« Pardon, frère Aldren. »

Le prêtre soupèse la gourde vide.

« Il y a une fontaine en bas. »

- Remonter auprès de Constance. → [Le maillon](03-Ce-qui-manque.md#le-maillon)

## Les manches

« Vous savez où elle habite ? »

« Je sais où elle passe ses matinées. »

Il se relève. Il aide Éléonore à remonter.

Devant Constance, il défait le bouton de sa manche droite. À gauche, il passe le pouce dans la boutonnière vide.

« Dites-lui qu’elle a bien fait de pas me le recoudre. Ça m’arrange. »

→ Les poignets

## Les poignets

Il remonte ses manches.

Aldren attend.

« Je prends la garde à la place de Constance Veyr, dit le garçon. Pour vingt-sept ans. C’est moi qui le demande. »

Personne ne bouge.

Le garçon tend les poignets.

- Rester près de lui. → Un silence · *accord_garcon = 1*

## Vos vingt-sept ans

« Et si je la relevais, moi ? »

Vous redonnez le carnet à Éléonore. Elle relit les trois lignes du Sanglier, puis vous le rend.

*choix_garcon = voyage*

Le fils de la couturière vous regarde.

« Vous lui avez dit combien en sont sortis ? »

« Il sait », répond Éléonore.

Elle se tourne vers vous.

« Dites-moi ce qui vous attend », dit Éléonore.

« Vingt-sept ans dans cette pièce. Les voix, jour et nuit. À la fin je saurai peut-être même plus mon nom. Et si j’arrive jusque-là, quand on me remplacera, j’aurai les mêmes chances que les dix autres. »

« Sept morts », dit-elle.

*registre = 1 et fiole_ysilde = 1*

Éléonore garde la main sur le registre.

« On a encore le livre et la fiole. »

Vous tendez la main vers Constance. Elle la prend.

- « Je prends la garde. » → Le serment · *Vous resterez au clocher pendant vingt-sept ans. · fin_karn = sonneur*
- « Laissez-moi encore un instant. » → [Le maillon](03-Ce-qui-manque.md#le-maillon)

## Le serment

Vous glissez le carnet dans votre sac.

Vous détachez votre ceinturon. Vous laissez l’épée contre le mur, là où le bois est sec.

« Éléonore, prenez mon sac. Tout ce qui est dedans, vous le rapporterez à qui de droit. »

*sacoche_perrine = 1*

Vous posez la sacoche de Perrine sur le dessus.

« Si elle demande pour la tache, c’est Berthe. »

*choix_garcon = promesse*

« J’ai promis au fils de la couturière de revenir lui dire si je trouvais une solution. »

Éléonore attend la suite.

« Dites-lui qu’il a bien fait de tenir bon. »

*choix_garcon = voyage*

« Et vous, dites-vous au garçon, rentrez chez votre mère. Elle a assez attendu. »

Éléonore rouvre le sac et vous rend le carnet.

« Celui-là, gardez-le. »

Vous le glissez dans votre poche et vous vous asseyez à côté de Constance.

« Je m’appelle {nom}. Je suis de Brumeval. Je prends votre place pour les vingt-sept prochaines années. »

- Tendre les poignets. → Un silence · *Éléonore emporte les objets du sac. Message au garçon en cas de promesse.*

## Un silence

Dans l’escalier, un peu de poussière tombe d’une marche à l’autre.

Constance ouvre les mains.

*fin_karn = gardien*

Le garçon se plie en deux. De l’argent lui enserre les poignets.

Il appelle sa mère. Une voix de femme sort de sa bouche en même temps que la sienne. Puis dix voix. Il serre les dents. Vous les entendez encore.

*fin_karn = sonneur*

Vous n’avez pas vu les chaînes changer de mains. Vous avez mal jusqu’aux épaules.

Une femme vous demande de l’eau. Un enfant réclame sa couverture. Vous essayez de leur dire de parler chacun leur tour.

Vous avez mille huit cent quarante-deux réponses.

Sur la route du sud, à des lieues de là, Lise s’arrête. Elle s’assied dans l’herbe, les deux pieds en sang.

Au clocher, Éléonore a posé deux doigts sous la mâchoire de sa mère. Ses lèvres bougent. Elle recommence à compter.

« Elle respire. »

Constance ouvre les yeux.

« Où est l’infirmière ? »

- Aider Éléonore à descendre sa mère. → Donnez-lui l’adresse · *fin_karn = gardien*
- Attendre sur la dernière marche. → La dernière marche · *fin_karn = sonneur*

## La dernière marche

Vous entendez Éléonore descendre avec sa mère. Vous l’entendez remonter.

Entre les deux, vous avez enterré un homme dans une cour, mis un drap à sécher et cherché votre sœur partout.

Vous n’avez jamais mis les pieds dans cette cour.

→ Le carnet sur la marche

## Le carnet sur la marche

« Elle est en bas, dit Éléonore. Des gens du village m’ont aidée. Ils se souviennent d’où ils viennent. »

Vous lui montrez du menton le carnet qui dépasse de votre poche. Elle le prend.

« Qu’est-ce que je dois en faire ? »

« Lisez-moi la première page, quand vous reviendrez. »

« Vous pensez que vous aurez oublié ? »

« J’aimerais autant ne pas avoir à vous le demander. »

Elle s’assied sur la dernière marche.

« On peut commencer aujourd’hui. »

- L’écouter lire. → La brèche

## Donnez-lui l’adresse

Éléonore descend à reculons, une marche à la fois. Vous soutenez sa mère par les coudes.

Au premier tournant, vous levez la tête.

« Je dirai à votre mère que vous êtes tout en haut. »

« Donnez-lui l’adresse », répond le garçon.

Vous attendez la suite. Il a toujours eu quelque chose à ajouter.

Cette fois, c’est tout.

En bas, un vieil homme vient vous aider. Il a une manche plus longue que l’autre.

- « Anselme ? » → La brèche

## La brèche

*fin_karn = gardien*

L’apothicaire se retourne.

*fin_karn = gardien et medaillon_montre_karn = 1*

« C’est vous ! Sur la route de Brumeval… Il pleuvait à verse. »

Il regarde votre manteau.

« Il a fini par sécher ? »

*fin_karn = gardien et medaillon_montre_karn ≠ 1*

« Excusez-moi. On se connaît ? »

« On s’est croisés sur la route. »

« Ah. On est nombreux, ce matin. »

*fin_karn = sonneur*

Éléonore laisse le carnet sur la dernière marche. Quand elle redescend, les gens se rassemblent autour d’un vieil homme en manteau brun.

Il s’appelle Anselme. Il veut savoir si quelqu’un se rappelle comment rentrer.

Les grandes portes sont toujours barrées.

*choix_garcon = voyage*

Aldren ouvre le passage des fondateurs. Il tient la porte et les regarde sortir un par un. Il connaît tous leurs noms.

*choix_garcon = voyage et fin_karn = sonneur*

Aldren invite le fils de la couturière à passer devant lui.

*choix_garcon ≠ voyage*

Il faut repasser par la brèche. Ceux qui ont des chaussures font la navette sur les pierres, un enfant ou un vieillard sur le dos.

De l’autre côté du rempart, les hommes du doyen surveillent toujours les portes.

Il leur faudra jusqu’au soir pour s’apercevoir que plus personne ne monte la garde au-dessus de leurs têtes.

→ [Le poste](08-Les-retours.md#le-poste)
