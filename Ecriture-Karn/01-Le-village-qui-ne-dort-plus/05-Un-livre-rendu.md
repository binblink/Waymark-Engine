# Le village qui ne dort plus · Un livre rendu

[Depuis le parvis](03-Le-marche.md#le-parvis) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/eglise.json) · [Découpage I.10](../../Les-Cloches-de-Karn/14-Decoupage.md)

La lettre est acquise chez Gaspard dans tous les parcours. Son examen préalable modifie la reconnaissance du geste. Le chasseur recopie le signet et remet le papier dans le traité de l’église. La note privée du manoir et le sort du garçon restent inconnus.

Les mentions en italique indiquent les variantes. Si Tobin a montré les dates, le joueur peut interroger Aldren sur Constance. Dans l’autre ordre, la comparaison se fait en quittant le cimetière. Le joueur peut la laisser de côté dans les deux cas.

## Frère Aldren

Un vieux prêtre est assis à une table, près de la porte. Il tient un livre ouvert à bout de bras.

« Frère Aldren ? »

« Un instant. »

Il rapproche le livre de son nez, soupire et vous le tend.

« Vous arrivez à lire le nom, là, en bas ? »

« Jeanne Roussel. »

→ La question des cloches

## La question des cloches

« Merci. Je lui ai déjà réclamé ce livre deux fois. Il était sous ma chaise. »

Il raye une ligne dans son registre.

« Et vous, qu’est-ce que vous cherchez ? »

« Pour commencer, vos cloches. J’en ai entendu deux hier soir. »

Aldren repose sa plume.

« Celle d’ici, on l’a descendue il y a vingt-sept ans. »

- « Qui a donné l’ordre ? » → Le clocher vide
- « Je peux aller voir ? » → Les étriers

## Les étriers

Aldren vous indique un escalier dans l’épaisseur du mur.

En haut, il faut vous baisser pour passer sous la poutre. Il reste deux étriers de fer, assez grands pour y passer le poing. La pluie entre par la baie et tombe sur les marches.

→ Le clocher vide

## Le clocher vide

*ordre_cloche = 1*

« Moi », répond Aldren.

« Vous étiez déjà prêtre ici ? »

« Oui. J’ai payé les hommes qui l’ont descendue. J’ai même gardé leur reçu. Si vous voulez vérifier, j’ai les comptes. »

« Je voudrais surtout savoir pourquoi vous l’avez fait. »

Il remet le bouchon sur l’encrier.

« Vous n’êtes pas le premier à me poser la question. »

*attache_vue = 1*

À votre retour, le prêtre vous tend un linge.

« Pour vos bottes. J’ai déjà eu un bras cassé dans cet escalier. »

« Alors les deux que j’ai entendues, elles sont où ? » demandez-vous.

« Si vous les trouvez, venez me le dire. »

*soupcon_karn = 0*

« Et dans les environs ? Il y a une autre église ? »

« Une cathédrale. À Karn. »

« C’est loin ? »

« Vous aurez surtout du mal à trouver quelqu’un pour y dire la messe. La ville est en ruines. »

*soupcon_karn = 1*

« Et à Karn ? » demandez-vous.

Aldren vous regarde.

« Vous connaissez Karn ? »

« De nom. »

« Il reste une cathédrale là-bas. Et tout autour, les ruines d’une ville. »

- « Constance Veyr a été enterrée la même année. Pourquoi ? » → Les funérailles *(dates_tobin = 1)*
- Demander les livres d’Éléonore. → Le registre de prêt

## Les funérailles

« Qui vous a parlé de Constance ? » demande Aldren.

« Tobin. Il se souvient très bien de l’enterrement. Et vous ? »

Le prêtre se lève et pousse la porte de l’église pour la fermer. Il revient s’asseoir.

*lest_connu = 1*

« Tobin a trouvé des pierres dans son cercueil », dites-vous.

« Je sais. Il m’a envoyé un garçon ce matin. »

« Je vous parle de ce que vous saviez le jour de l’enterrement. »

*lest_connu = 0*

« Il a ouvert trois cercueils, dites-vous. Pas un seul corps. »

« Il m’a fait prévenir ce matin. »

« C’est pas ce matin qu’on a enterré Constance. »

« J’ai dit la messe », répond Aldren.

« Et la cloche ? »

Aldren ne répond pas tout de suite.

« Vous savez ce que je me rappelle de cette messe ? Gaspard a gardé le manteau de Constance sur les genoux tout du long. »

« Frère Aldren, est-ce qu’on a sonné pour elle ? »

« Voilà une question que sa fille m’a posée, elle aussi. »

Il reprend sa plume.

« Et qu’est-ce que vous lui avez répondu ? »

« Que c’était à son père de lui raconter cette journée. »

→ Le registre de prêt

## Le registre de prêt

« Je voudrais voir les derniers livres qu’Éléonore Veyr vous a rendus. Son père m’envoie. »

Aldren tourne le registre vers lui.

« Elle en prenait parfois trois d’un coup. Et elle me les rapportait un par un. »

Son doigt descend le long de la page.

« Là. Un traité sur les morts, pour les recherches de son père. »

Il vous montre deux dates. À gauche, l’emprunt. À droite, le retour. Éléonore a rendu le livre avant de disparaître.

« C’est la dernière fois que vous l’avez vue ? »

« Oui. Elle m’a demandé si je croyais qu’on pouvait leur parler. »

« Aux morts ? »

« Je lui ai dit qu’on pouvait toujours essayer. Elle voulait savoir s’ils répondaient. »

- Demander à voir la carte de Karn. → La carte de Karn *(soupcon_karn = 1)*
- Demander à voir le traité. → Le signet
- Examiner les autres emprunts d’Éléonore. → Intelligence 12 · Les autres emprunts

## Les autres emprunts

*Réussite*

Vous remontez la colonne des emprunts.

« Les aventures du chevalier sans tête ? »

« Un excellent ouvrage », dit Aldren.

« Elle l’a emprunté onze fois. »

« Douze. La première fois, elle savait pas encore lire. »

« Qui lui faisait la lecture ? »

« Son père. »

Aldren garde un instant le doigt sur la ligne.

« Il faisait toutes les voix. »

*Échec*

Vous remontez trois mois d’emprunts avant de comprendre que les petites croix indiquent les livres abîmés.

« Vous cherchez quelque chose ? » demande Aldren.

« Je commence à me poser la question. »

- Demander à voir la carte de Karn. → La carte de Karn *(soupcon_karn = 1)*
- Demander à voir le traité. → Le signet

## La carte de Karn

« Éléonore a trouvé une carte de Karn dans un de vos livres. Vous sauriez lequel ? »

« Elle vous a dit ça ? » demande Aldren.

« J’aimerais bien lui poser la question moi-même. »

Le prêtre se lève et tire un gros volume de l’étagère derrière lui. Il déplie une carte collée à l’intérieur de la couverture.

« Là. Brumeval. Et de l’autre côté, Karn. »

Sur le papier, il y a à peine deux doigts entre les deux noms.

« Elle vous a demandé comment y aller ? »

« Non. Elle m’a emprunté une feuille de papier. »

« Pour recopier la carte ? »

« Je lui ai donné une feuille, monsieur. Je ne suis pas resté derrière son épaule. »

Aldren remet le volume à sa place.

→ Le signet

## Le signet

Aldren va chercher le traité. Un bout de papier dépasse de la tranche.

« Vous voulez bien me laisser la table ? » demandez-vous.

Le prêtre emporte son registre. Vous ouvrez le livre au signet. Deux phrases, d’une écriture serrée.

Père a dépensé une fortune pour retrouver un homme capable de parler aux morts. Il aurait peut-être dû commencer par écouter les vivants.

*barre_des_t = 1*

Vous reconnaissez le crochet sur le t d’« écouter ». Pour vous en assurer, vous sortez la lettre que Gaspard vous a donnée. Sur « mettant », la barre traverse les deux t et revient à gauche. Exactement comme sur le signet.

*barre_des_t = 0*

Vous sortez la lettre que Gaspard vous a donnée. Dans le mot « mettant », une seule barre traverse les deux t et revient en crochet sur la gauche. Vous retrouvez le même crochet sur le t d’« écouter ».

C’est bien elle.

- Recopier les deux phrases dans le carnet. → La convocation

## La convocation

Vous remettez le signet à sa place. Aldren revient chercher le livre.

« Il y a quelqu’un d’autre que je cherche. Le fils de la couturière. »

Le prêtre garde le traité sous le bras.

« Sa mère vous a montré la convocation ? »

« Oui. Il devait recevoir une charge honorifique. En quoi ça consiste ? »

« Le conseil a dû prévenir sa mère. »

« Le conseil lui a dit que les cloches avaient pris son fils. Moi, je vous demande ce qu’il venait faire ici. »

*date_convocation = 1*

Vous ouvrez le carnet à la date que vous avez recopiée.

« Il avait rendez-vous ici le jour où les cloches ont recommencé à sonner. »

« Il faudrait lui poser la question », dit Aldren.

« À qui ? »

« Au conseil. »

- « Vous l’avez vu, oui ou non ? » → La sacristie
- Ranger le carnet et prendre congé. → La sacristie

## La sacristie

*insiste_garcon = 1*

« Sa mère m’a posé la même question », dit Aldren.

« Et vous lui répondez quoi ? »

« Qu’elle peut venir me la poser aussi souvent qu’elle le souhaite. »

*insiste_garcon = 0*

Vous rangez le carnet. Aldren se lève, le livre sous le bras.

« Si vous voyez sa mère, dites-lui qu’elle peut venir me trouver quand elle veut. »

« Elle préférerait que vous passiez chez elle. Ça lui éviterait de fermer boutique pour rien. »

Aldren pousse la porte de la sacristie avec le coude.

« Excusez-moi. »

Il disparaît à l’intérieur. Vous entendez le bruit d’assiettes qu’on empile. Puis le prêtre reparaît sur le seuil.

« Vous êtes encore là ? »

« J’attendais de savoir ce que je dois dire à sa mère. »

Il baisse les yeux. Une cuillère dépasse de sa poche.

« Si vous le retrouvez, venez me prévenir », dit-il.

Cette fois, il ferme la porte.

- Retourner au marché. → La carte

## La même année

En redescendant vers le marché, vous vous arrêtez sur les marches du poste. Vous posez le carnet sur votre genou.

En face du nom de Constance Veyr, vous écrivez ce que vous a dit Aldren. Il y a vingt-sept ans, on a descendu la cloche de Brumeval. La même année, on a enterré Constance.

*ordre_cloche = 1*

Et c’est Aldren qui a donné l’ordre de décrocher la cloche.

*lest_connu = 1*

D’après Tobin, il y avait des pierres dans le cercueil quand il l’a ouvert.

Vous entourez les deux dates. La prochaine fois que vous verrez le prêtre, vous lui demanderez ce qu’il a fait le jour des funérailles.

- Revenir sur la place. → La carte
