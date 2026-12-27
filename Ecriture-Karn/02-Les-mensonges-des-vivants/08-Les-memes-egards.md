# Les mensonges des vivants · Les mêmes égards

[Passage précédent](07-Les-comptes-des-Veyr.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/sortie.json) · [Découpage](../../Les-Cloches-de-Karn/14-Decoupage.md)

II.11, jour 4. Mortemer attend le chasseur, avec ou sans le livre.

## Les mêmes égards

Au bout de la rue, un homme plie une feuille d’une seule main. Vous reconnaissez le geste avant de distinguer le visage.

*registre = 0*

« Vous marchez vite », dit Mortemer.

« Vous m’attendez depuis longtemps ? »

« Assez pour avoir eu le temps de réfléchir à ce que je vais vous demander. »

*voie_registre = vol*

Un coin du livre dépasse de votre manteau. Mortemer le remarque.

*registre = 1 et voie_registre ≠ vol*

Mortemer désigne le paquet sous votre bras.

*registre = 1*

« De la lecture ? »

« Pour m’endormir. »

« Moi, les comptes me tiennent éveillé. »

Mortemer relève les yeux.

*mortemer_informe = 0*

« Vous m’aviez caché que vous cherchiez Éléonore Veyr. »

« J’ai dû oublier de vous le dire. »

*mortemer_informe = 1*

« Vous m’avez dit au Sanglier que vous cherchiez Éléonore Veyr. J’espère que vous n’avez pas renoncé. »

Il glisse le papier dans sa manche.

« Quand vous la retrouverez, confiez-la au conseil. Nous la traiterons avec les mêmes égards que le fils de la couturière. »

- *seconde_fraude = 1* « Comme votre second tirage ? » → Le pli
- *seconde_fraude = 0* « Mettez-moi ça par écrit. » → La parole du doyen
- *sort_recu = garde ou sort_recu = familles ou sort_recu = silence* Lui parler des lanternes. → L’huile du gué

## L’huile du gué

« C’est bien vous qui avez fait éclairer le gué. »

« Oui. Pourquoi ? »

« Cette nuit, un homme est tombé dans la rivière. Colin l’a vu à temps. »

Le doyen sort la feuille de sa manche.

« Vous croyez qu’il en faudrait d’autres ? »

Il a déjà pris de quoi écrire.

- *seconde_fraude = 1* « Parlons plutôt du tirage d’Isolde. » → Le pli
- *seconde_fraude = 0* « Écrivez plutôt ce que vous me demandez. » → La parole du doyen

## Le pli

« L’urne que vous teniez il y a vingt-sept ans. Combien de billets au nom d’Isolde ? »

« Vous avez vu le papier. »

Mortemer déplie sa feuille et passe le pouce sur le pli.

« Vous me reprochez d’avoir choisi une femme pour en sauver trois cents. »

« Vous avez surtout choisi la femme de quelqu’un d’autre. »

Il marque le pli de l’ongle.

« Naturellement. »

- « Et cette fois, pourquoi pas vous ? » → Les manchettes
- Le laisser partir. → Les hommes du doyen

## La parole du doyen

« Juste deux lignes, dites-vous. Vous voulez que je remette Éléonore Veyr au conseil. Vous mettez la date et vous signez. »

« Ma parole ne vous suffit pas ? »

« Vous venez de trouver une autre façon de dire non. »

Mortemer lisse sa manche.

« Un ordre écrit de ma main, ça finit toujours par arriver entre les mains de quelqu’un d’autre. »

- *rencontre_garcon = 1 ou entretien_veyr = 1* « Pourquoi ne pas prendre la relève ? » → Les manchettes
- Reprendre le chemin du gué. → Les hommes du doyen

## Les manchettes

« Si je comprends bien, vous avez besoin de quelqu’un qui accepte la place d’Isolde. Vous savez ce qui l’attend. Vous êtes de Brumeval. »

« C’est exact. »

« Alors ? »

Théobald lisse ses manchettes, l’une après l’autre.

« Quelqu’un devait tout de même continuer à gouverner. »

Il vous salue de la tête et remonte vers le poste.

- Descendre vers la porte sud. → Les hommes du doyen

## Les hommes du doyen

Deux hommes quittent le porche d’en face et vous emboîtent le pas. À la porte sud, vous vous arrêtez. Eux aussi.

« Vous pouvez marcher à côté. À cette distance, vous allez finir par me monter sur les talons. »

Le plus grand vous rejoint.

« Monsieur de Mortemer voudrait qu’on arrive avant vous. Vous avez une idée de l’endroit où elle est passée ? »

« C’est lui qui vous paie ? »

« Il nous paie pour marcher. » Son camarade regarde du côté du gué.

- Mentir sur la route du sud. → eloquence 12 · réussite, La mauvaise route · échec, Les voitures
- *couronnes ≥ 8* Acheter une heure d’avance. (8 couronnes) → Une heure
- Leur barrer le passage. (Combat · les hommes du doyen sont deux) → La patrouille privée
- Les laisser prendre de l’avance. → Devant vous

## Les voitures

« Vous avez vérifié les voitures de la route du sud ? » demandez-vous.

« J’ai passé la matinée à interroger les cochers. »

Il tend la main.

« Maintenant, si vous avez autre chose à proposer, c’est le moment. »

Son camarade a déjà quelques pas d’avance.

- *couronnes ≥ 8* Acheter une heure d’avance. (8 couronnes) → Une heure
- Leur barrer le passage. (Combat · les hommes du doyen sont deux) → La patrouille privée
- Les laisser prendre de l’avance. → Devant vous

## La mauvaise route

« Vous avez vérifié les voitures de la route du sud ? »

« On a parlé aux cochers. »

« L’un d’eux a pris une passagère après la première côte. Il vous l’a dit ? »

Les deux hommes se consultent. Le grand envoie l’autre chercher des chevaux.

Vous avez le temps de passer le gué avant de les voir revenir. Cette fois, ils prennent la direction de Karn.

- Regagner la cabane. → De retour au refuge

## Une heure

Vous comptez huit couronnes dans sa paume.

« J’ai besoin d’une heure. »

« Ça vous laisse le temps d’aller où ? »

« Pour le savoir, il faut me rendre l’argent. »

Les deux hommes s’installent sur le muret. Quand vous vous retournez, ils partagent déjà les pièces.

Depuis le sentier de la cabane, vous les verrez finalement prendre la direction des ruines.

- Retrouver Ysilde. → De retour au refuge

## Devant vous

Les hommes du doyen passent devant vous. À la sortie du village, ils prennent le chemin de Karn.

Vous auriez préféré qu’ils perdent un peu de temps à chercher.

Au gué, vous les voyez encore sur la hauteur. L’un d’eux fait signe à l’autre de presser le pas.

- Remonter chez Ysilde. → De retour au refuge

## Un peu de temps

Les deux hommes reprennent leur souffle au bord du chemin.

« On est censés passer devant lui », dit le plus grand.

« Eh bien vas-y. »

Vous les laissez se mettre d’accord. Depuis le gué, vous les apercevez enfin qui montent vers Karn. Ils ont perdu du temps. Pas la piste.

- Rejoindre Ysilde. → De retour au refuge

## Le fossé

Vous vous réveillez dans le fossé de la route du sud. Quelqu’un a pris la peine de vous tirer du chemin.

Vous vérifiez vos affaires. Rien ne manque.

*registre = 1*

Même le registre est là. On leur avait dit d’arriver les premiers. Pas de vous fouiller.

Sur la hauteur, les deux hommes du doyen marchent déjà vers les ruines. Quand vous atteignez le gué, ils ont disparu derrière la crête.

- Gagner la cabane. → De retour au refuge

## La patrouille privée

*Combat.*

- Victoire → Un peu de temps
- Fuite → Devant vous
- Défaite → Le fossé
