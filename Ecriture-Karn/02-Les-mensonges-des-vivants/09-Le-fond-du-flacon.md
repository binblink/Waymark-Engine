# Les mensonges des vivants · Le fond du flacon

[Passage précédent](08-Les-memes-egards.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/nuit_dix_sept.json) · [Découpage](../../Les-Cloches-de-Karn/14-Decoupage.md)

II.12, soir du jour 4 et nuit 17. La promesse faite à Ysilde reste indépendante du registre.

## De retour au refuge

Ysilde vous ouvre avec un tisonnier à la main.

« J’ai vu passer deux hommes. »

« Les chiens de Mortemer. Ils vont à Karn. »

« Alors on va fermer les volets. »

Elle repose le tisonnier et vous fait entrer.

*soins_ysilde_j4 = 1*

« Je vous ai déjà donné tout ce que je pouvais aujourd’hui. Asseyez-vous au moins. »

*soins_ysilde_j4 = 0*

Elle ouvre sa boîte de remèdes.

« Voyons un peu dans quel état vous revenez. »

- *soins_ysilde_j4 = 0* La laisser vous soigner. (Tous les PV · soin du jour) → Le vieux feuillet
- Passer à table. → Le vieux feuillet

## Le vieux feuillet

À côté de la fiche d’Aubin, vous remarquez un bout de papier jauni, épinglé à part.

Constance Veyr

Elle m’a donné une vie.

Je lui en dois une.

*entretien_veyr = 1*

« Gaspard m’a parlé du premier tirage. »

« J’avais dix-neuf ans, dit Ysilde. C’est moi qu’ils avaient choisie. »

*entretien_veyr = 0*

« Qu’est-ce que vous lui devez ? »

« Ma place ici. J’avais dix-neuf ans quand on a tiré mon nom pour le clocher de Karn. Constance a découvert que c’était truqué. Elle les a fait recommencer. C’est son nom qui est sorti. »

Ysilde reprend son pilon.

« Ça fait vingt-sept ans qu’elle garde les morts à ma place. »

*entretien_veyr = 0 et rencontre_garcon = 0*

« Elle est vivante ? Mais elle a une tombe au cimetière. »

« Il fallait bien qu’ils en creusent une. »

- « Et aujourd’hui, vous pourriez prendre sa place ? » → Dix-neuf ans
- Parler de la bibliothèque. → Le compte des foyers

## Dix-neuf ans

Le pilon s’immobilise.

« Vous pensez que je me suis jamais posé la question ? »

Elle regarde le vieux papier.

« À dix-neuf ans, j’étais terrifiée. J’en ai quarante-six aujourd’hui. »

« Et ? »

« Je suis toujours terrifiée. »

Elle passe un doigt sur le bord du mortier.

« Constance a refusé qu’on m’enferme dans ce clocher. Je crois pas qu’elle apprécierait beaucoup que j’y entre pour lui faire plaisir. »

Elle reprend son pilon.

« Alors j’essaie de lui rendre sa vie. C’est nettement plus compliqué. »

- Lui raconter la visite au manoir. → Le compte des foyers

## Le compte des foyers

*registre = 1*

Vous posez le grand livre sur la table. Ysilde se lave les mains avant d’y toucher.

« Vous les avez tous ? »

« Les gens de Karn ? Mille huit cent quarante-deux noms. Même les enfants. »

Ysilde tourne les pages. À côté du nom de chaque famille, la liste des biens. En face, celui qui en a hérité.

« C’est drôle, dit-elle. »

« Quoi donc ? »

« À peu de chose près, c’est encore le plan des terres de Brumeval. »

À la fin, une autre main a dressé l’inventaire des réserves emportées hors de Karn.

« Qu’est-ce qui a tué tous ces gens ? »

« Une épidémie, dit Ysilde. On leur a demandé de rester chez eux et d’attendre le remède. »

« Et il est arrivé quand ? »

Elle tourne la page.

*registre = 0*

« Et les comptes ? » demande Ysilde.

« Ils sont restés chez les Veyr. »

Elle se rassoit. Vous lui racontez ce que le garde vous a dit du clerc et de son départ précipité.

« S’il travaille pour le conseil, dit-elle, il a peut-être lu la même chose qu’Éléonore. »

Vous repensez à Mortemer qui vous attendait au bout de la rue.

« Il avait l’air de savoir exactement qui chercher. »

- *registre = 1* Examiner les réserves. → Le fond du flacon
- *registre = 0* Revenir à Éléonore. → La réponse d’Ysilde

## Le fond du flacon

Au début, des sacs de farine. Ensuite, des couvertures, du savon. Puis une page entière de fioles.

Réserves du dispensaire de Karn. Sorties par le passage de service. À conserver pour l’usage des familles fondatrices.

Sous la liste, la recette du remède.

« Ils l’avaient donc, dites-vous. Et ils sont partis avec. »

Ysilde relit la page.

« C’est pas possible. »

Elle ouvre un placard et pose une petite fiole sur la table.

« J’en ai donné à Lise la semaine dernière. »

Elle tire le bouchon. Une odeur amère vous prend à la gorge.

« Ma mère m’a appris à le préparer. La sienne le lui avait appris avant elle. »

- « C’est la même recette ? » → Trois cents ans

## Trois cents ans

« Jusqu’à la dernière goutte. »

Ysilde regarde le fond du flacon.

« Bon sang… Ça fait trois cents ans qu’on se soigne avec ça. »

Elle le rebouche et le pousse vers vous.

« Emportez-le. »

« Vous pensez que ça peut encore servir à quelqu’un ? »

« Je sais pas. Mais s’il y a encore quelqu’un là-haut pour le réclamer, j’aimerais bien qu’on lui réponde autre chose que demain. »

- Emporter la fiole. (Remède de Karn · objet de quête) → La réponse d’Ysilde
- La laisser à Ysilde. → Sur la table

## Sur la table

« Vous en aurez plus besoin que moi », dites-vous.

Ysilde montre le placard du menton. Derrière la porte entrouverte, vous distinguez une rangée de flacons identiques.

« Vous êtes sûr de vouloir monter là-haut les mains vides ? »

La petite fiole est toujours à portée de votre main.

- La glisser dans votre sac. → La réponse d’Ysilde
- La laisser ici. (Vous partirez sans le remède de Karn.) → La réponse d’Ysilde

## La réponse d’Ysilde

*promesse_ysilde = 1*

« Hier matin, dit Ysilde, vous m’avez promis que vous demanderiez à Éléonore ce qu’elle voulait. »

« Je m’en souviens. »

« Moi aussi. »

Elle pose sur la table la boîte en fer où elle range ses lettres.

« Elle est partie pour Karn. Elle voulait retrouver sa mère et faire revenir ceux qui étaient déjà partis. »

« Et vous l’avez laissée y aller seule ? »

« Vous essayerez de lui faire changer d’avis. Vous me direz comment vous vous en êtes sorti. »

*promesse_ysilde = 0*

« Elle est à Karn, n’est-ce pas ? »

« Si je vous réponds, vous me promettez de la laisser choisir ? »

« Je vous ai déjà répondu. »

« Alors moi aussi. »

Elle pousse la boîte en fer au fond de l’étagère.

Vous avez vu les hommes du doyen prendre la route des ruines. Et vous savez où reprendre la piste d’Aubin. Demain, vous irez à Karn.

- *promesse_ysilde = 1* Lire le dernier message. → La veille de son départ
- *promesse_ysilde = 0* Préparer le départ. → Depuis son départ

## La veille de son départ

« Elle m’a laissé ça la veille de partir. »

Sous le mot d’Éléonore, un feuillet plus ancien. Un témoin y raconte avoir retrouvé un appelé à Karn. Il respirait encore.

Vous lisez les quelques lignes de la fille de Gaspard.

Ils sont peut-être encore vivants. Si c’est vrai, je peux encore faire quelque chose.

Si c’est faux…

Je préfère le découvrir moi-même.

Ysilde reprend le feuillet.

« Elle avait déjà son sac sur le dos quand elle m’a demandé si je pensais qu’elle devait y aller. »

- Sortir le carnet. → Depuis son départ

## Depuis son départ

Vous regardez les fiches au mur.

« Quand Éléonore est partie, il y en avait combien ? » demandez-vous.

« Dix. On a accroché la dixième fiche ensemble. »

Vous ouvrez votre carnet sur une page blanche. Ysilde vous dicte les six noms qui manquaient à Éléonore.

Hugues. Mathilde. Germain.

Anselme. Perrine. Aubin.

« Six », dites-vous.

« Pour l’instant. »

*repere_aubin = 1*

Sous les noms, vous dessinez deux pierres et la branche qui marque la piste au col.

*repere_aubin = 0*

Sous les noms, vous dessinez le rocher où vous avez perdu la trace d’Aubin. Il faudra reprendre la piste de jour.

- Préparer la paillasse. → La ligne suivante

## La ligne suivante

Cette nuit, la première cloche vous réveille. À la seconde, vous entendez Ysilde remuer dans son lit.

Vous attendez un cri du côté de la rivière.

Rien.

Quand vous rallumez la bougie, Ysilde est déjà debout. Elle prend un carré de papier sous le mortier.

« Vous allez écrire quoi ? » demandez-vous.

« La date. »

Elle trempe votre plume dans l’encrier, écrit la date et vous rend la plume.

Dans votre carnet, sous le nom d’Aubin, vous laissez une ligne vide.

- Poursuivre vers Karn. → Attribuer un point au corps et un à l’esprit, puis [Les oignons](../03-La-ou-les-morts-attendent/01-Les-oignons.md)
