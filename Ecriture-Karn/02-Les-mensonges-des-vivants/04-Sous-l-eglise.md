# Les mensonges des vivants · Sous l’église

[Le refuge](01-Le-refuge.md) · [Les portes du village](02-Les-portes-du-village.md) · [La maison de Lise](03-La-maison-de-Lise.md) · [La nuit au gué](05-La-nuit-au-gue.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/cellule.json)

II.06 et II.07, jour 3. Copier l’ordre et rencontrer le prisonnier sont deux décisions indépendantes.

## Le repas

La porte de la sacristie est entrouverte. Vous entendez le même bruit de vaisselle qu’hier.

Aldren en sort à reculons, un plateau dans les mains. Du pain, un bol de soupe et une cuillère qui menace de tomber.

Vous vous écartez pour le laisser passer. Il ne vous a pas vu.

Au bout de la nef, le prêtre s’arrête devant une petite porte. Il cale le plateau contre son ventre pour libérer une main.

La cuillère tombe.

« Bon Dieu. »

Il regarde vers l’autel.

« Pardon. »

Il ramasse la cuillère et l’essuie sur sa manche.

- Le suivre sans bruit. → agilite 12 · réussite, Sous la nef · échec, La marche qui craque
- Lui parler de la convocation. → Le nom sur la liste
- Le laisser partir et retourner sur la place. → Brumeval, jour 3

## La marche qui craque

Vous posez le pied sur la première marche. Le bois craque.

« Je vous ai déjà dit de voir le conseil », dit Aldren, sans se retourner.

« Comment vous savez que c’est moi ? »

« Vous êtes le seul à m’avoir suivi. Les autres m’attendent en haut. »

Il remonte une marche.

« Vous voulez bien me laisser descendre ? La soupe va refroidir. »

- Lui rappeler la convocation. → Le nom sur la liste
- Remonter sur la place. → Brumeval, jour 3

## Le nom sur la liste

« Frère Aldren, la femme qui vient tous les jours réclamer son fils aux gardes… »

« Je sais de qui vous parlez. »

« J’ai lu la convocation. Il devait venir vous voir le soir où les cloches ont recommencé. »

Le prêtre serre le plateau contre lui.

« Sa mère a dormi au village toutes les nuits depuis sa disparition. Elle se souvient même des boutons qui manquent à sa chemise. »

« Qu’est-ce que vous lui avez dit ? »

« Rien. Je préfère que vous le fassiez vous-même. Je l’ai vue au pied des marches. »

Il regarde la porte de l’église. La soupe tremble dans le bol.

« Descendez avec moi. »

- Suivre Aldren. → La clé et le billet

## Sous la nef

Vous attendez que la lumière de sa bougie disparaisse au tournant.

En bas, un couloir donne sur une petite pièce voûtée. Aldren pose le plateau sur un pupitre. Il tire une clé et un feuillet du tiroir.

« Qui, cette nuit ? » demande une voix derrière la porte.

Aldren déplie le papier.

« Perrine. La messagère. »

Il ouvre, passe le plateau, puis ressort avec celui de la veille. La clé tourne deux fois.

Le prêtre range la clé et le feuillet dans le tiroir.

Vous vous glissez derrière un pilier pour le laisser remonter.

- Ouvrir le tiroir. → La clé et le billet

## La clé et le billet

*aldren_absent = 0*

Au bas de l’escalier, Aldren pose le plateau sur un pupitre. Il ouvre un tiroir pour prendre une clé et en sort deux papiers.

« Qui, cette nuit ? » demande une voix derrière la porte.

Aldren lit le premier feuillet.

« Perrine. La messagère. »

La clé tourne deux fois. Il dépose le plateau à l’intérieur.

« Laissez-nous une minute », vous demande-t-il.

Le second papier est resté sur le pupitre.

*aldren_absent = 1*

Le tiroir accroche. Vous le soulevez légèrement et la clé glisse contre votre paume.

Sous le relevé des absences, vous trouvez un billet plié en quatre. Le papier est usé aux plis, comme si on le relisait souvent.

Garder le garçon sous clé. Porter son nom au relevé des disparus.

Théobald de Mortemer

Vous entendez la cuillère racler le fond du bol.

- Recopier l’ordre et la signature. → La porte
- Remettre le billet en place. → La porte

## La porte

*ordre_detention = 1*

Vous comparez les deux textes, mot à mot, puis refermez votre carnet.

*aldren_absent = 1*

La clé est lourde. Depuis l’escalier, vous entendez la voix du prêtre qui accueille quelqu’un dans l’église.

« Vous êtes encore là ? » demande le garçon.

Vous approchez de la porte.

« Je ne suis pas le prêtre. »

Un silence.

« Tant mieux. »

*aldren_absent = 0*

Aldren ressort et tire la porte derrière lui.

« Un ordre écrit ? » demandez-vous.

« J’ai tenu à l’avoir. Le jour où sa mère viendra ici, je veux pouvoir lui montrer qui a décidé ça. »

Il laisse la clé dans la serrure.

« Il ne me parle presque plus. Vous aurez peut-être plus de chance. »

- Entrer et écouter le garçon. → La chemise bleue
- Repartir sans lui parler. → En remontant

## En remontant

*aldren_absent = 1*

Vous remettez la clé sous les deux papiers. Vous retenez le tiroir pour qu’il ne claque pas.

*aldren_absent = 0*

Vous vous écartez pour laisser Aldren tourner la clé. Le prêtre la remet dans le tiroir, à côté du billet.

Dans la nef, une vieille dame essaie de rallumer un cierge avec la flamme du voisin.

« Vous pourriez me tenir ça ? »

Vous prenez son livre de prières. Elle a le temps d’allumer trois autres cierges avant que vous vous décidiez à le lui rendre.

- Retourner sur la place. → Brumeval, jour 3

## La chemise bleue

*aldren_absent = 1*

Vous tournez la clé et ouvrez doucement.

*aldren_absent = 0*

Vous demandez à Aldren de vous laisser seuls. Vous attendez de l’entendre remonter avant de pousser la porte.

La chemise est bleue. Un bouton manque au col, un autre au poignet gauche.

« Votre mère m’a parlé de vous. »

Le garçon se lève si vite que le bol se renverse.

« Elle va bien ? »

« Elle passe ses matinées à engueuler les gardes. »

## Le banc

Il baisse la tête. Vous croyez d’abord qu’il pleure.

« Elle a fait pareil quand j’ai eu la fièvre. Elle a passé trois jours à engueuler le médecin. »

Il essuie le banc avec sa manche et vous fait une place.

« On lui a dit quoi ? »

« Que les cloches vous avaient pris. »

- Lui demander pourquoi on le garde ici. → L’honneur

## L’honneur

« Ils voulaient que je prenne la relève au clocher de Karn. Ils m’ont dit que ma mère serait fière. »

« Et vous avez refusé ? »

« Quand j’ai su ce que c’était, oui. J’ai dit que j’irais raconter aux gens ce qu’ils allaient me faire. Le soir même, j’étais ici. »

« Qui vous a prévenu ? »

Il rentre la tête dans les épaules.

« Ça, ils me l’ont demandé aussi. »

Vous baissez la voix.

« J’ai lu une lettre d’Éléonore. Elle pensait avoir sauvé une vie. »

Le garçon regarde la porte ouverte.

« Vous voulez bien la pousser ? »

- Refermer la porte sans la verrouiller. → Ce qu’on lui a demandé

## Ce qu’on lui a demandé

« C’est elle qui m’a dit pour sa mère. »

« La mère d’Éléonore ? »

« Constance. Ça fait vingt-sept ans qu’elle garde les morts de Karn dans sa tête. Il paraît que maintenant elle ne reconnaîtrait même plus sa fille. »

*dates_tobin = 1*

Vous revoyez le nom sur la tombe.

« On l’a enterrée. »

« C’est ce qu’on m’avait dit aussi. »

*dates_tobin = 0*

« Elle est encore là-haut ? »

« C’est ce que m’a dit sa fille. »

Le garçon redresse le bol du bout du pied.

« Il faut que j’accepte de prendre sa place. Ils ne peuvent pas m’y obliger. »

« Alors pourquoi vous garder sous clé ? »

« Pour que je me taise. Pour me faire changer d’avis, le frère Aldren a trouvé autre chose. »

- « La liste de ce matin ? » → Sept ans

## Sept ans

« Tous les matins. Je lui ai demandé d’arrêter. Et puis un jour il est remonté sans rien dire. J’ai frappé à la porte jusqu’à ce qu’il revienne. »

Il se frotte les yeux avec les poignets.

« C’était qui, ce jour-là ? » demandez-vous.

« Mathilde. La fille du tanneur. »

Au Sanglier, Mortemer vous avait parlé de la chaussure retrouvée au gué.

« Elle avait sept ans. J’ai dit au prêtre de sortir. Le lendemain, j’ai demandé le nom suivant. »

Vous restez assis à côté de lui.

« Dites-moi, combien de personnes faut-il que je laisse mourir avant d’avoir le droit de vouloir vivre ? »

- L’aider à sortir et lui conseiller de fuir. → La sortie
- Lui promettre de chercher une autre solution. → Une autre solution
- L’encourager à aller voir Constance, libre de refuser. → Voir Constance

## La sortie

« Vous sauriez sortir d’ici sans qu’on vous voie ? »

Il lève un doigt.

Vous entendez des pas au-dessus de vos têtes. Une porte grince.

« La sacristie, murmure-t-il. Attendez. »

Un long raclement sur les dalles.

« Sa chaise. Maintenant. »

Vous laissez la clé dans la serrure. Il monte devant vous, en enjambant la dernière marche.

Vous entrouvrez la porte qui donne sur la nef. Une vieille dame prie devant les cierges, le dos tourné. Vous vous glissez derrière les piliers jusqu’à la petite porte latérale.

Dehors, il vous retient par le bras.

« J’irai chez ma mère ce soir. »

« C’est là qu’ils vous chercheront. »

« Je sais. Elle saura où me mettre. »

Vous lui conseillez de quitter Brumeval avec elle dès qu’ils le pourront.

« Vous lui dites rien, hein ? Je veux qu’elle me voie. »

- Le laisser filer et revenir sur la place. → Brumeval, jour 3

## Une autre solution

« Donnez-moi un peu de temps. Je vais chercher un autre moyen de faire taire ces cloches. »

« Vous savez où chercher ? »

« Je commence à avoir une idée. »

Il vous regarde assez longtemps pour vous faire regretter d’avoir dit ça.

« Et si je me sauvais ? »

« Je peux vous laisser sortir. »

Il secoue la tête.

« Ils iraient chez ma mère. Je préfère attendre ici. »

Vous rouvrez la porte.

« Quand vous aurez trouvé, vous viendrez me le dire vous-même ? »

« Oui. »

Il tend la main pour vous serrer la vôtre. Sa manche lui tombe sur les doigts.

- Refermer la cellule à sa demande. → La clé rendue

## Voir Constance

« Allez la voir. Demandez à Aldren de vous y conduire. »

« Et une fois là-haut, vous serez combien à me demander de dire oui ? »

« Vous pourrez toujours refuser. »

« Ça, je le sais. C’est après avoir vu dans quel état elle est que je ne sais pas si j’y arriverai. »

Il ramasse le pain tombé sous le banc et en casse un morceau.

« D’accord. J’irai avec le prêtre. Mais je ne lui promets rien d’autre. »

« Vous voulez que je lui dise ? »

« Non. Pour une fois, c’est moi qui aurai quelque chose à lui annoncer. »

- Laisser le garçon attendre Aldren. → La clé rendue

## La clé rendue

Avant que vous partiez, le garçon vous rappelle.

« Dites rien à ma mère. Elle descendrait me chercher. »

« Vous en êtes sûr ? »

« Elle viendrait toute seule. Et ils la garderaient aussi. »

Vous lui donnez votre parole et refermez la porte à double tour.

*aldren_absent = 1*

Vous remettez la clé dans le tiroir. En haut de l’escalier, Aldren vous barre le passage. Il regarde derrière vous.

« Il est toujours là », dites-vous.

*aldren_absent = 0*

Vous retrouvez Aldren dans la sacristie et lui rendez la clé.

« Il vous a parlé ? »

« Assez pour que j’aie une question à vous poser. »

Le prêtre attend.

« Et vous, frère Aldren ? Pourquoi vous ne prendriez pas sa place ? »

« Mon devoir est d’assurer la transmission. »

« Vous semblez avoir une très haute opinion du sacrifice. »

« Il est parfois nécessaire. »

« Surtout quand il s’agit de celui des autres. »

- Retourner sur la place. → Brumeval, jour 3
