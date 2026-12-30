# Là où les morts attendent · Sept noms

[Le médecin](04-Le-medecin.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_cinq.json) · [Éléonore](../../Les-Cloches-de-Karn/Personnages/Eleonore.md#dans-les-catacombes)

III.08, jour 5. Après la rencontre, le joueur peut rester à Karn ou ramener Éléonore au manoir. La confirmation du départ sert de point de retour depuis la fin.

## Sept noms

La lampe se rallume. Éléonore se lève derrière les pierres. Elle a de la poussière jusque dans les sourcils.

*destination_confirmee = 1*

« Ysilde m’a montré votre dernier mot. Vous pensiez qu’ils étaient encore en vie. »

*destination_confirmee = 0*

« Pourquoi venir ici toute seule ? »

« On avait la preuve qu’un des disparus respirait encore. Je me suis dit que les autres aussi, peut-être. »

Elle pose la lampe sur une pierre.

→ La chaise d’Éléonore

## La chaise d’Éléonore

« Ysilde vous a gardé votre chaise, dites-vous. Elle veut que vous veniez lui raconter la suite. »

« Elle va être servie. »

*question_portrait = 1*

Elle sourit. La petite dent de travers est bien en bas, à gauche.

Éléonore vous regarde.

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

Vous attendez. Elle desserre les doigts.

« J’ai dit au fils de la couturière ce qui l’attendait s’il prenait la place de ma mère. Lui, il a pu choisir. Perrine, qu’est-ce qu’on lui a demandé ? »

*choix_garcon = promesse ou choix_garcon = voyage ou choix_garcon = libre*

« Le garçon, ils l’ont enfermé sous l’église le soir même, dites-vous. »

« Il leur a dit que c’était moi ? »

« Non. »

*choix_garcon = libre*

« Il est toujours là-bas ? »

« Je l’ai fait sortir. Sa mère le cache. »

*garcon_entendu = 1*

« Mortemer a fait enfermer le garçon sous l’église, dites-vous. Je l’ai entendu derrière la porte. »

« Vous avez pu lui parler ? »

« Non. »

Éléonore baisse les yeux.

« Continuez, s’il vous plaît. »

- « Aubin. Et cette nuit, Colin. » → Vivant · *lecture_noms = voix*
- Lui tendre le carnet. → Vivant · *lecture_noms = silence*
- « Ce garçon, vous lui deviez la vérité. » → Vivant · *lecture_noms = verite*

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

« Il y a un registre des foyers au manoir. Je n’ai pas pu l’emporter. »

« Et le remède ? »

*fiole_ysilde = 1*

« Oui. Et j’ai même le remède. »

Vous sortez la fiole.

« C’est Ysilde qui l’a préparé. »

« Tout ça tient dans votre poche ? »

« Le livre, j’ai eu du mal. »

*fiole_refusee = 1*

« Oui. Et Ysilde avait le remède. Je l’ai laissé chez elle. »

*registre = 0*

« Je ne sais même pas quel remède ils leur avaient promis. »

*fiole_presentee = 1*

Vous relisez les vers.

« Les portes avant le remède. Anselme m’a dit la même chose quand j’ai voulu lui donner la fiole. »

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

- Rendre la lampe à sa propriétaire. → [Trois coups](06-Le-courrier-en-souffrance.md#trois-coups)

## Rentrer à Brumeval

« Votre père vous attend. Rentrez avec moi. »

Éléonore regarde vers l’escalier.

*fiole_ysilde = 1*

« On a les noms. On a le remède. Et vous voulez rentrer ? »

« Montrez-moi encore votre poignet. Vous comptez passer comment ? »

Elle rabat sa manche.

« Allons chercher du renfort chez votre père, dites-vous. »

*fiole_refusee = 1*

« Vous voulez que je laisse ma mère ici ? »

« Vous avez les noms. Il vous manque le remède. Allons le chercher chez Ysilde. »

*registre = 0*

« Vous voulez que je laisse ma mère ici ? »

« Il nous faut ce livre. Votre père sait où le trouver. »

« Et les villageois ? Combien disparaîtront pendant ce temps ? »

Vous ne trouvez rien à répondre.

Éléonore replie ses notes.

« D’accord. Mais vous direz à mon père, devant moi, que je repars dès qu’on est prêts. Vous me le promettez ? »

*solde_abandonne = 1*

Vous avez déjà cédé les cent cinquante couronnes du contrat contre le registre.

- « Non. Restons ici. » → Retour à la lumière
- Donner votre parole et la raccompagner. → Par les jardins · *Vous quitterez la région. L’aventure s’arrête ici.*

## Par les jardins

« Promis. »

*Jour 6 et choix_garcon = voyage et Après le Sonneur*

« Venez avec nous », dit Éléonore au garçon.

« Je rentre avec frère Aldren. »

« Dans cette cellule ? »

« Sinon, les gardes iront chez ma mère. »

*Jour 5*

Vous rendez la lampe à la femme au balai. Pendant qu’elle vérifie le niveau d’huile, Éléonore range dans sa poche ce qui reste du couteau de son père.

Vous repassez la brèche. Les cloches vous rattrapent dans le ravin. Éléonore s’arrête.

« Dix-huit. »

*Jour 6*

Éléonore glisse la lettre de Perrine dans sa poche. En repassant la brèche, vous vous retournez tous les deux.

Germain traverse la rue avec son seau.

« C’est affreux, dit-elle. J’espérais qu’il pleuvrait. »

« Pourquoi ? »

« Ça aurait évité à Germain de porter toute cette eau. »

Bien avant le poste, Éléonore quitte le chemin.

« Par ici. En partant, j’avais accroché ma jupe à… »

Elle dégage un bout de tissu d’une épine.

« Voilà. »

Le sentier débouche dans les jardins des Veyr. Éléonore frappe au carreau. Gaspard ouvre la porte, sa serviette à la main.

« Papa, je repars. »

Il la prend dans ses bras.

« Tu pourrais au moins me laisser le temps de te dire bonjour. »

- Tenir parole devant Gaspard. → Le solde · *Contrat rempli. +150 couronnes si solde_abandonne = 0. Le registre, la fiole, la boîte et la sacoche en possession du chasseur restent au manoir.*

## Le solde

*Avant le Sonneur*

« Dès que vous saurez comment franchir cet escalier, votre fille retourne à Karn. C’est convenu. »

*Après le Sonneur*

« On a vu votre femme. Dès que vous serez prêts, votre fille repart la rejoindre. C’est convenu. »

Gaspard regarde sa fille.

« Elle a encore la mèche », dit Éléonore.

Gaspard tire une seconde chaise devant son bureau.

« Alors on s’y met tout de suite. »

*registre_remis = 1*

Vous posez le registre devant Éléonore.

*voie_registre = vol*

Gaspard passe la main sur la couverture.

« Il me semblait bien qu’il en manquait un. »

*fiole_remise = 1*

À côté du livre, vous laissez la fiole d’Ysilde.

*registre_remis = 0*

« Papa, j’ai besoin de la clé des archives. »

Il la détache de sa ceinture.

*boite_confiee = 1 et souvenir_constance ≠ 1*

Vous sortez la boîte à musique. Gaspard la pousse vers sa fille.

« Tu la lui feras écouter. »

*boite_confiee = 1 et souvenir_constance = 1*

Vous sortez la boîte à musique.

« Elle s’est souvenue du deuxième refrain, papa. »

Il s’assied.

*sacoche_confiee = 1*

Vous posez la sacoche de Perrine sur le bureau.

« Je la lui rendrai », dit Éléonore.

*solde_abandonne = 0*

Gaspard compte cent cinquante couronnes et vous fait signer le reçu.

*solde_abandonne = 1*

Gaspard ouvre le tiroir de sa caisse.

« Vous m’avez déjà payé avec ce livre. »

Il referme le tiroir.

- Prévenir Marrek pour Colin. → La relève · *message_colin = 1*

## La relève

*choix_garcon = promesse ou choix_garcon = voyage ou garcon_entendu = 1*

Éléonore vous retient une seconde.

« Le fils de la couturière, je m’en occupe. »

*issue_marrek = refus*

On frappe. Gaspard va ouvrir. Vous reconnaissez la voix du capitaine.

« J’ai un papier pour votre fille. Vous le lui donnerez quand elle rentrera. »

Gaspard le fait entrer. Marrek découvre Éléonore assise au bureau, puis vous aperçoit.

« Vous avez retrouvé Colin ? »

« Sur le rempart de Karn. Il attend la relève. »

Le capitaine regarde par la fenêtre.

« Je vais être en retard. »

*issue_marrek ≠ refus*

Vous arrachez une page de votre carnet.

« Vous pouvez faire porter ça au capitaine Marrek ? »

Gaspard attend que vous ayez fini d’écrire.

Colin. Rempart de Karn. Il attend la relève.

Vous pliez la feuille en deux. Gaspard la glisse dans sa poche.

« Je la lui donnerai en main propre. »

Vous repartez par les jardins. À travers la haie, vous apercevez deux hommes du conseil à la grille. Ils surveillent la rue.

Vous retrouvez le sentier sans vous faire voir.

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

*Jour 6 et choix_garcon = voyage et Avant le Sonneur*

Aldren et le garçon ont trouvé l’escalier gardé. Le soir de votre départ, la clé a tourné de nouveau sous l’église.

*Jour 6 et choix_garcon = voyage et Après le Sonneur*

Le soir de votre départ, le garçon entre dans sa cellule. Aldren tourne la clé.

Le lendemain, Éléonore passe chez Ysilde. Sa chaise est à sa place.

*fiole_refusee = 1*

Elle en revient avec la fiole dans sa poche.

*choix_garcon = voyage et Jour 5*

Pendant ce temps, Aldren emmène le garçon à Karn. Le Sonneur leur barre l’escalier. Le soir, le garçon retrouve sa cellule.

*Jour 6*

Au manoir, Gaspard et sa fille se mettent au travail. Éléonore déplie la lettre de Perrine.

« Il faut aussi des lits, papa. »

- À la prochaine sonnerie. → La boiserie · *Jour 5*
- Quelques jours plus tard. → [La lettre de la sœur de Lise](../04-La-derniere-sonnerie/04-Le-retour.md#la-lettre-de-la-sœur-de-lise) · *Jour 6*

## La boiserie

Les soirs suivants, au manoir, Gaspard et sa fille travaillent côte à côte. Quand les cloches sonnent, Éléonore se lève et trace un trait sur la boiserie, près de la fenêtre.

Un soir, Gaspard lui tend un couteau neuf.

« Tu vas te couper avec ce qui reste du mien. »

- Refermer le livre. → Le mercenaire

## Le mercenaire

Fin complète. Débloque le profil libre en partie normale.
