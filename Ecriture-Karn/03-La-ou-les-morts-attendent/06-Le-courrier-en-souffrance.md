# Là où les morts attendent · Le courrier en souffrance

[Sept noms](05-Sept-noms.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_cinq.json) · [Promesses et fins](../../Les-Cloches-de-Karn/15-Promesses-et-fins.md)

III.09, du soir du jour 5 au réveil du jour 6. Le chasseur et Éléonore restent à Karn. En cas de retour immédiat au manoir, la sonnerie les rattrape dans le ravin et toute cette séquence est omise.

## Trois coups

La femme au balai soulève la lampe pour voir combien d’huile il reste.

« Demain, vous apportez la vôtre. »

De l’autre côté de la rue, une femme frappe à une porte. Deux coups. Le troisième avec le pied.

Éléonore s’arrête.

« Perrine. »

Vous la reconnaissez aussi. Elle attend qu’on lui ouvre. Par la fenêtre, on voit la rue d’à côté. Il ne reste que la façade.

Perrine pose un carnet sur le rebord, termine une ligne et arrache la page.

« Mademoiselle, vous pourriez remettre ça aux soldats devant les portes ? »

Elle tend la feuille à Éléonore.

« Prenez-la par le coin. L’encre est encore fraîche. »

- Lire par-dessus l’épaule d’Éléonore. → La demande de secours

## La demande de secours

Au bas de la feuille, le même nombre a été corrigé trois fois.

« C’est le nombre de malades ? » demande Éléonore.

« Non, les lits qui nous manquent. On a déjà mis les petits à deux par lit. »

Éléonore reprend la lettre depuis le début.

« Vous demandez des médicaments… Vous n’en avez toujours pas reçu ? »

« On nous avait pourtant promis trois jours. »

Éléonore baisse les yeux. Elle a de l’encre sur le pouce.

« Je suis désolée, Perrine. »

« C’est pas votre faute, mademoiselle. »

- *sacoche_perrine = 1* · Rendre sa sacoche à Perrine. → La réponse · *sacoche_perrine = 0, souvenir_perrine = 1*
- *sacoche_perrine = 1* · Garder la sacoche. → La réponse
- *sacoche_perrine = 0* · « Vous avez fait tout ce chemin à pied ? » → La réponse

## La réponse

*souvenir_perrine = 1*

Perrine passe la courroie sur son épaule. Sa main trouve tout de suite la boucle.

« Vous avez mis du temps à me la rapporter. »

Elle frotte du pouce une tache ronde sur le cuir et soupire.

« Quelqu’un a encore posé sa bière dessus. »

« C’était pas la mienne. »

« J’espère bien. Vous me l’aviez promis. »

*souvenir_perrine = 1 et courrier_examine = 1*

Elle soulève le rabat. Elle tire sa feuille de tournée et la retourne.

« Chez les Roux, faut passer par derrière. »

« Le chien », dites-vous.

Elle lève les yeux vers vous.

Vous attendez. Elle rabat le cuir.

*sacoche_perrine = 1*

Vous remontez la courroie sur votre épaule. Perrine suit le geste des yeux.

« Si vous avez de la place là-dedans, vous devriez y mettre la lettre. Les poches, ça prend l’eau. »

Éléonore souffle sur l’encre.

*sacoche_perrine = 0 et souvenir_perrine = 0*

« Oui, dit Perrine. J’ai mes habitudes. Je fais les fermes le matin et je finis par les maisons de la ville. »

Elle se masse l’épaule à l’endroit où la courroie a laissé sa marque.

Perrine regarde du côté des portes.

« Alors ? Ils ont répondu ? »

Éléonore a toujours la lettre à la main.

« Pas encore. »

« Bon. Je repasserai demain matin. »

- « Où est-ce qu’on peut vous trouver ? » → Au-dessus de la boutique · *lettre_perrine = 1*

## Au-dessus de la boutique

« C’est moi qui vous trouverai », dit Perrine.

Elle tourne au coin de la rue.

Éléonore glisse la lettre entre ses notes. L’ombre de la cathédrale gagne la rue.

« Vous voulez toujours aller voir l’escalier ? » vous demande-t-elle.

« Demain. J’aimerais bien voir ce qui m’attrape. »

Elle vous conduit chez elle. C’est comme ça qu’elle appelle une pièce au-dessus d’une boutique, juste en face de la femme au balai. Il y a encore un toit, une porte et, dans un coin, un tas de paille.

« Je vous laisse le lit », dit-elle.

Vous regardez la paille.

« Et vous ? »

« Je prends l’autre moitié. »

- Ouvrir les volets pour laisser entrer un peu de jour. → Quand les cloches sonnent

## Quand les cloches sonnent

En bas, Germain passe avec son seau. À la première cloche, il le pose au milieu de la rue.

Vous cherchez le clocher. L’avancée du toit vous le cache.

Le balai se tait.

Devant la cathédrale, un petit pied nu s’arrête de se balancer.

« Regardez », murmure Éléonore.

Au bout de la rue, Perrine attend, le poing levé contre une porte.

La deuxième cloche sonne.

Une goutte tombe du bord du seau. Puis une autre.

→ Quand le son s’éteint

## Quand le son s’éteint

Quand le son s’éteint, Perrine frappe. Germain reprend son seau. Le balai racle les pavés.

« Ils font ça toutes les nuits ? »

Éléonore hoche la tête.

« La première fois, j’ai cru qu’ils écoutaient pour savoir qui venait les rejoindre. »

- Ouvrir le carnet à la page des disparus. → Après Colin · *nuit_18 = 1*

## Après Colin

Éléonore s’assied à côté de vous sur la paille.

« Vous pouvez me redire les noms ? »

Vous commencez par Hugues. Elle reprend avec vous à partir de Germain. Quand vous arrivez à Colin, elle se tait.

Sous le nom de Colin, vous écrivez 18.

« Vous saurez quoi mettre à côté ? » demande-t-elle.

« Il faudra retourner chez Ysilde. »

Il fait trop sombre pour écrire, maintenant. Vous refermez le carnet.

« Si demain matin j’en oublie un, vous me le direz ? » demandez-vous.

« Oui, dit Éléonore. Et si c’est moi ? »

- « Je vous le dirai. » → Fin du chapitre III

## Fin du chapitre III

*Au réveil, vous récupérez 50 % de vos PV maximum.*

*Attribuer un point au corps et un à l’esprit. Après validation, passer au jour 6 et appliquer le repos une seule fois, sur le nouveau maximum.*

- Continuer. → Les sept noms au réveil · *jour = 6*

## Les sept noms au réveil

« Hugues. »

Vous ouvrez les yeux. Il fait jour. Éléonore est assise au bord de la fenêtre.

« Mathilde », dites-vous.

« Germain. »

« Anselme. »

« Perrine. »

« Aubin. »

« Colin. »

Le carnet est resté fermé entre vous deux.

On frappe. Deux coups, puis un troisième en bas de la porte.

« Ils ont répondu ? » demande Perrine.

Éléonore va lui ouvrir.

« Pas encore. »

« Alors j’ai le temps. Vous me la prêtez une minute ? »

Éléonore lui tend la lettre. Perrine s’appuie contre le chambranle, corrige le nombre une quatrième fois et lui rend la feuille.

« Combien de lits en plus ? » demande Éléonore.

« En moins, mademoiselle. »

- Descendre avec Éléonore. → [La nef](../04-La-derniere-sonnerie/01-Le-Sonneur.md#la-nef)
