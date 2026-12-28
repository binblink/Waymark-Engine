# Là où les morts attendent · Sept noms

[Le médecin](04-Le-medecin.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_cinq.json) · [Éléonore](../../Les-Cloches-de-Karn/Personnages/Eleonore.md#dans-les-catacombes)

III.08, jour 5. Après la rencontre, le joueur peut rester à Karn ou ramener Éléonore au manoir. La confirmation du départ sert de point de retour depuis la fin.

## Sept noms

« Il vous paie combien ? »

« Moins que prévu si vous restez ici. »

Dans le noir, un petit rire vous répond.

« Alors vous allez être déçu. »

Vous entendez battre le briquet. La lampe se rallume. Éléonore se lève derrière les pierres. Elle a de la poussière jusque dans les sourcils.

*destination_confirmee = 1*

« Ysilde m’a montré votre dernier mot. Vous pensiez qu’ils étaient encore en vie. »

*destination_confirmee = 0*

« Pourquoi venir ici toute seule ? »

« On avait la preuve qu’un des disparus respirait encore. Je me suis dit que les autres aussi, peut-être. »

Elle pose la lampe sur une pierre.

« Combien, depuis que je suis partie ? J’en ai compté cinq. »

« Sept. »

Elle ferme les yeux.

« Je connais leurs noms ? »

« Certains. »

« Alors dites-les-moi. »

- Ouvrir le carnet. → Perrine · *eleonore_retrouvee = 1*

## Perrine

« Hugues. Mathilde. Germain. Anselme, l’apothicaire. Perrine… »

Éléonore vous prend le poignet.

« C’est elle qui portait mes lettres à Ysilde. »

Vous attendez.

« La dernière fois, elle m’a demandé si elle devait attendre une réponse. Je lui ai dit que je serais partie avant son retour. »

Elle desserre les doigts.

« J’ai dit au fils de la couturière ce qui l’attendait s’il prenait la place de ma mère. Lui, il a pu choisir. Perrine, qu’est-ce qu’on lui a demandé ? »

Éléonore baisse les yeux.

« Continuez, s’il vous plaît. »

- « Aubin. Et cette nuit, Colin. » → Vivant · *lecture_noms = voix*
- Lui tendre le carnet. → Vivant · *lecture_noms = silence*
- « Vous lui deviez la vérité. » → Vivant · *lecture_noms = verite*

## Vivant

*lecture_noms = voix*

Éléonore vous demande le carnet. Elle reprend la liste depuis le début.

*lecture_noms = silence*

Elle lit tout bas. Vous l’entendez buter sur le nom de Perrine, puis viennent Aubin et Colin.

*lecture_noms = verite*

« Ce qu’ils en ont fait, c’est leur affaire. »

« Et les deux autres ? »

Vous lui passez le carnet. Elle lit les sept noms.

Elle remonte la page. Son pouce s’arrête sur le mot « Vivant ».

« Germain, c’est celui qui porte de l’eau ? »

« Oui. Il croit que sa maison brûle. »

« Je sais. Hier, on a vidé six seaux. »

Elle rapproche la page de la lampe.

« Germain. J’ai passé la moitié de la matinée avec lui et j’ai pas réussi à lui faire dire son nom. »

- « Et qu’est-ce qu’ils mangent, tous ces gens ? » → Les vergers

## Les vergers

« Il reste des pommes et des poires dans les vergers. Certains vont les cueillir. Pour les autres, je laisse des fruits et de l’eau là où je les vois passer. »

*pommes_visite = 1*

« Il y a une petite sur la place, dites-vous. Elle vend des cailloux. »

« À la petite, j’ai laissé une vraie pomme. Elle l’a rangée avec les autres. »

Vous lui indiquez où trouver Anselme et Colin.

« L’un attend un convoi devant les portes. L’autre attend la relève sur le rempart. »

Éléonore garde le doigt sur le nom de Perrine.

« Si c’était à refaire, je le dirais encore à ce garçon. »

Du bout de l’ongle, elle a fait un petit trou dans le papier.

« Je ne sais pas comment je vais dire ça à Perrine. »

- « Qu’est-ce que vous avez trouvé ici ? » → Les quatre vers

## Les quatre vers

Éléonore ramasse la lampe.

« Baissez la tête. »

Vous passez derrière l’éboulis. À ras du sol, elle a dégagé quatre lignes gravées dans la pierre.

« Avec la pluie, tout ce pan de mur s’est écroulé. Deux jours que je gratte là-dessous avec mon couteau. Tenez, lisez. »

Que leurs noms soient rendus aux oubliés.

Que leurs portes soient ouvertes.

Que leur parvienne enfin le secours promis.

Alors seulement les cloches se tairont.

« Quels noms ? » demandez-vous.

« Tous ceux qu’on a enfermés ici. Il faut les appeler, leur ouvrir les portes et leur apporter ce qu’on leur avait promis. »

- Lui montrer la copie de l’ordonnance. → Le premier signataire

## Le premier signataire

« Ils promettaient de livrer les remèdes dans les trois jours. »

« Qui a signé ? » demande Éléonore.

« Regardez le premier nom. »

Elle baisse les yeux.

« Veyr. »

*registre = 1*

Vous ouvrez le registre à la page où son nom revient six fois.

« Votre famille a hérité de toute la rue. »

« Attendez. Là, à gauche… Ce sont les anciens propriétaires ? »

« Et tous ceux qui vivaient avec eux. Même les enfants. »

Elle tourne une page, puis une autre.

« Vous les avez tous ? »

*registre = 0*

Elle retourne la feuille.

« Vous avez les noms de ceux qui ont signé. Moi, il me faut ceux des gens qui sont restés derrière ces portes. »

« Je sais. »

« Et le remède ? »

*fiole_ysilde = 1*

« Oui. Et j’ai même le remède. »

Vous sortez la fiole.

« C’est Ysilde qui l’a préparé. »

Éléonore écarte la lampe pour mieux voir le flacon.

« Tout ça tient dans votre poche ? »

« Le livre, j’ai eu du mal. »

*fiole_refusee = 1*

« Oui. Et Ysilde avait le remède. Je l’ai laissé chez elle. »

*registre = 0*

« Je n’ai rien à vous donner. »

- « Et votre mère ? » → Au pied du clocher · *vers_lus = 1*

## Au pied du clocher

« Elle est là-haut. L’escalier du clocher part de la nef. J’ai pas pu poser le pied sur la première marche. »

« Qu’est-ce qui vous en empêche ? »

« Le Sonneur. Il se met en travers. J’ai essayé de me glisser sous son bras. »

Elle vous montre son poignet. Les marques de doigts en font le tour.

« Et si vous arriviez jusqu’à elle, qu’est-ce que vous feriez ? »

« Je lui dirais que c’est moi. Je lui laisserais le temps de me reconnaître. »

*promesse_ysilde = 1*

Vous repensez à la promesse faite à Ysilde.

« Et vous, qu’est-ce que vous voulez ? »

« La sortir de là. »

- « Vous avez pensé à prendre sa place ? » → Prendre sa place
- Chercher ensemble un moyen de monter. → Retour à la lumière
- Proposer de rentrer à Brumeval. → Rentrer à Brumeval

## Prendre sa place

« Mon père a passé vingt-sept ans à chercher quelqu’un pour la remplacer. Vous croyez que j’y ai jamais pensé ? »

Elle frotte son poignet.

« Et puis on sait même pas si elle survivrait à la relève. »

« Vous avez peur de finir comme elle ? »

« Chaque fois que je ferme les yeux. J’ai dit à ce garçon qu’il avait le droit de refuser. J’essaie de croire que ça vaut aussi pour moi. »

- Chercher ensemble un moyen de monter. → Retour à la lumière
- Proposer de rentrer à Brumeval. → Rentrer à Brumeval

## Retour à la lumière

« On va déjà aller voir cet escalier, dites-vous. »

Éléonore se baisse pour ramasser son couteau. De la lame, il ne reste plus qu’un bout de fer arrondi.

« Il faudra que j’en rachète un. »

« Vous y teniez ? »

« Il est à mon père. Il s’en sert pour ouvrir son courrier. »

Elle vous précède dans l’escalier. En haut, elle protège la flamme du creux de la main.

« Avant d’entrer, il faut que je rende la lampe. La dame me compte l’huile. »

- Terminer l’extrait. → Fin de l’extrait

## Rentrer à Brumeval

« Votre père a de quoi vous aider. Rentrez avec moi. »

Éléonore regarde vers l’escalier.

« Vous voulez vraiment que je l’abandonne ici ? »

« Je veux que vous reveniez avec une solution. Votre mère a déjà attendu vingt-sept ans. Elle peut attendre quelques jours de plus. »

« Et les villageois ? Combien disparaîtront pendant ce temps ? »

Vous ne trouvez rien à répondre.

Éléonore replie ses notes.

« D’accord. Mais vous direz à mon père, devant moi, que je repars dès qu’on a trouvé. Vous me le promettez ? »

*solde_abandonne = 1*

Vous avez déjà cédé les cent cinquante couronnes du contrat contre le registre.

- « Non. Restons ici. » → Retour à la lumière
- Donner votre parole et la raccompagner. → Par les jardins · *Vous quitterez la région. L’aventure s’arrête ici.*

## Par les jardins

« Promis. »

Vous rendez la lampe à la femme au balai. Pendant qu’elle vérifie le niveau d’huile, Éléonore range dans sa poche ce qui reste du couteau de son père.

Vous repassez la brèche et redescendez par le ravin. Les hommes de Mortemer peuvent attendre longtemps devant les grandes portes.

Bien avant le poste, Éléonore quitte le chemin.

« Par ici. En partant, j’avais accroché ma jupe à… »

Elle dégage un bout de tissu d’une épine.

« Voilà. »

Le sentier débouche dans les jardins des Veyr. Gaspard vous voit de sa fenêtre. Quand il arrive en bas, il tient encore sa serviette à la main.

« Papa, je repars. »

Il la prend dans ses bras.

« Tu pourrais au moins me laisser le temps de te dire bonjour. »

- Tenir parole devant Gaspard. → Le solde · *+150 couronnes si solde_abandonne = 0*

## Le solde

« Dès que vous aurez trouvé comment faire sortir votre femme de là, votre fille y retourne. C’est convenu. »

Gaspard tire une seconde chaise devant son bureau.

« Alors on s’y met tout de suite. »

*solde_abandonne = 0*

Il compte cent cinquante couronnes et vous fait signer le reçu.

*solde_abandonne = 1*

Il ouvre le tiroir de sa caisse.

« On avait dit le registre, lui rappelez-vous. »

Il referme le tiroir.

En repartant, vous croisez deux hommes du conseil à la grille. Par la haie, vous en voyez un troisième au bout du sentier. Mortemer fait surveiller les sorties.

*issue_marrek = refus*

Marrek arrive à pied. Il vous demande si vous avez retrouvé Colin.

« Sur le rempart de Karn. Il attend la relève. »

Le capitaine regarde les hommes à la grille.

« Je vais être en retard. »

- Quitter la vallée. → Les soirs suivants

## Les soirs suivants

*issue_marrek = refus*

Avant de rendre son insigne, Marrek remet à Éléonore l’ordre signé de Mortemer.

*choix_garcon = promesse*

Sous l’église, au repas suivant, le fils de la couturière demande à Aldren si le chasseur est rentré.

« Il est reparti. »

Le garçon laisse refroidir sa soupe.

*choix_garcon = libre*

La couturière traverse la cour avec une assiette couverte. Chez la voisine, son fils lui ouvre avant qu’elle ait frappé.

*choix_garcon = voyage*

Le lendemain, Aldren emmène le garçon à Karn. Le Sonneur leur barre l’escalier. Le soir, le garçon retrouve sa cellule.

Les soirs suivants, au manoir, Gaspard et sa fille travaillent côte à côte. Quand les cloches sonnent, Éléonore se lève et trace un trait sur la boiserie, près de la fenêtre.

Un soir, Gaspard lui tend un couteau neuf.

« Tu vas te couper avec ce qui reste du mien. »

- Refermer le livre. → Le mercenaire

## Le mercenaire

Fin complète. Débloque le profil libre en partie normale.
