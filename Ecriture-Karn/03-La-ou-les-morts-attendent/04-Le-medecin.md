# Là où les morts attendent · Le médecin

[Une ville en plein jour](03-Une-ville-en-plein-jour.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_cinq.json) · [Les pommes rouges](../../Les-Cloches-de-Karn/12-Quetes-annexes.md#10--les-pommes-rouges--8-min)

III.07, jour 5. Le médecin reste près des grandes portes. La fiole et le médaillon restent au chasseur. L’étal est facultatif et disparaît des choix à la descente dans les catacombes.

## Le médecin

« Vous apportez les remèdes ? »

Un vieil homme vous retient par le bras. Une manche de son manteau brun lui couvre la main. L’autre s’arrête au poignet.

Vous reconnaissez Anselme, l’apothicaire de Brumeval.

*anselme = passe*

Sur la route du sud, il avait levé la main à votre passage. Vous aviez continué votre chemin.

*anselme = question*

La dernière fois que vous l’avez vu, il cherchait qui l’avait appelé après la deuxième cloche.

*anselme = aide*

La première fois aussi, il avait mis du temps à vous lâcher.

*anselme = escorte*

Vous l’avez laissé devant chez lui. Vous avez même attendu qu’il tourne la clé.

« Anselme ? »

Il se penche pour regarder derrière vous.

« Combien de voitures ? »

« Quelles voitures ? »

« Celles du convoi. J’ai deux salles pleines et plus rien à donner aux malades. »

- *fiole_ysilde = 1* Lui tendre la fiole d’Ysilde. → Le convoi · *fiole_presentee = 1*
- « Le convoi n’est pas là. » → Le convoi · *fiole_presentee = 0*

## Le convoi

*fiole_presentee = 1*

« Je n’ai que ça. »

Vous lui tendez la fiole d’Ysilde. Il vous repousse doucement la main.

« Gardez-la au sec. »

« Vous n’en voulez pas ? »

Il regarde les grandes portes.

« Pas avant qu’elles s’ouvrent. On commencera par les enfants. »

Vous rangez la fiole.

*fiole_presentee = 0*

« Vous êtes sûr ? » demande Anselme.

« J’ai vu des hommes devant les portes, mais aucune voiture. Ils attendent peut-être le reste du convoi au bas de la côte. »

Anselme s’assied sur une marche.

« Vous croyez ? »

Vous hésitez.

« D’ici, on ne voit pas le bas de la côte. »

Au-dessus de vous, quelqu’un marche sur le rempart.

« Le soldat, là-haut, dit Anselme. Il a promis de me prévenir dès qu’il verrait les voitures. »

- *medaillon = 1* Lui montrer le médaillon. → L’oiseau d’étain · *medaillon_montre_karn = 1*
- Lever les yeux vers le rempart. → La relève

## L’oiseau d’étain

Vous sortez le médaillon de votre poche. Anselme passe le pouce sur l’oiseau d’étain. Le bout de l’aile accroche sa peau.

*anselme = aide*

« Vous avez réussi à la faire partir ? »

« Quoi donc ? »

Il vous montre le coude.

« La boue. J’aurais pas dû frotter. »

*anselme = escorte*

« Vous m’avez raccompagné. »

« Oui. »

« Jusqu’à ma porte. »

Il sourit.

« J’ai dû vous le demander une bonne dizaine de fois. »

« Anselme, regardez-moi. Vous savez où vous êtes ? »

Il ouvre la bouche. Les pas s’arrêtent au-dessus de vous.

Anselme vous rend le médaillon.

« Si le convoi arrive pendant ma tournée, faites-moi appeler. Je suis le médecin. »

- Lever les yeux vers le rempart. → La relève

## La relève

Un homme pieds nus fait les cent pas sur le rempart. À chaque tour, il s’accroupit derrière le parapet pour jeter un œil sur la route.

Une tresse de laine jaune lui serre le poignet. La laine s’effiloche.

*colin_blesse = 1*

Un bandage sale lui enveloppe la main.

Vous ouvrez la bouche pour l’appeler. De l’autre côté des portes, un homme tousse.

Vous lancez un gravillon contre le mur. Colin se retourne.

Vous lui faites signe de descendre. Il secoue la tête.

« J’attends la relève », dit-il tout bas.

Vous cherchez l’escalier qui monte de la cour. Il en reste trois marches.

Quand vous relevez la tête, Colin a repris sa ronde.

- Prendre la rue de la cathédrale. → La lampe · *colin_rempart = 1*

## La lampe

Devant la cathédrale, une femme balaie le seuil d’une maison sans toit. Elle vous laisse passer puis ramène soigneusement la poussière dans la rue.

« Vous avez vu une jeune femme passer par ici ? »

« Celle qui m’emprunte ma lampe ? »

Elle désigne du manche de son balai l’entrée des catacombes, au pied de la cathédrale.

« Elle y est depuis ce matin. Elle va encore me brûler toute mon huile. »

Une petite fille assise derrière un étal effondré vous fait signe. Elle a sept ans, à peu près. Elle a perdu une chaussure. Son pied nu se balance sous la planche.

« Mes dernières pommes, monsieur. Après, je ferme. »

- Voir ce qu’elle vend. → Les pommes rouges · *pommes_visite = 1*
- Descendre dans les catacombes. → Sous la cathédrale

## Les pommes rouges

Elle fait rouler un caillou peint en rouge sur une planche inclinée. Vous le rattrapez de justesse.

« Celle-là, il faut la manger aujourd’hui. Elle est un peu tapée. »

Vous la retournez. Il manque un éclat d’un côté.

« Et celle-ci ? »

Vous montrez la plus ronde, posée à part sur un carré de toile.

« Elle est réservée. »

Vous gardez le caillou ébréché au creux de la main.

« C’est combien ? »

« Une feuille. Les jaunes, je les prends aussi. »

- Payer avec une feuille morte. → La monnaie · *pommes_choix = achat*
- Attendre la cliente avec elle. → La cliente · *pommes_choix = attente*

## La monnaie

Vous ramassez une feuille morte coincée entre deux planches. Elle l’examine à la lumière du jour.

« Vous avez pas plus petit ? »

Vous faites mine de fouiller vos poches.

« J’ai bien une moitié de feuille. »

« Non, gardez-la. Je vais vous rendre la monnaie. »

Elle compte trois gravillons dans votre paume.

« Des pépins ? »

« Plantez-les. Dans six ans, vous aurez des pommes. »

« Et d’ici là ? »

« D’ici là, vous venez chez moi. »

Elle sourit. Il lui manque une dent de devant.

Elle pousse les gravillons du bout de l’index pour vous montrer comment les espacer. Puis elle pose sa main à plat contre la vôtre.

→ Les mains

## La cliente

Vous reposez le caillou et vous vous asseyez à côté d’elle. Chaque fois que la femme au balai passe devant l’étal, la petite lève les yeux.

« C’est pour elle, la belle pomme ? »

« Non, c’est pour ma mère. Elle passe en rentrant du travail. »

« Elle travaille où ? »

« Chez le boulanger. C’est lui qui a fait le gâteau pour mon mariage. »

Vous tournez la tête vers elle.

« Votre mariage ? »

Elle baisse les yeux vers ses mains. Son pouce frotte la base de son annulaire.

→ Les mains

## Les mains

« Ce ne sont pas mes mains. »

Elle écarte les doigts.

« Elles sont beaucoup trop petites. »

Elle lève les yeux vers vous.

« Qu’est-ce que j’ai fait de cette enfant ? »

Vous vous penchez vers elle.

« Vous m’entendez ? »

Elle hoche la tête. Vous attendez.

« Vous voulez un sac pour les pommes ? »

Un caillou roule jusqu’au bord de l’étal. Vous l’arrêtez du bout du doigt.

« Il faut que je ferme, dit-elle. Vous pouvez tenir l’autre bout ? »

Elle tire une vieille bâche de dessous les planches.

- L’aider à couvrir l’étal. → La fermeture · *etal_couvert = 1*
- Descendre dans les catacombes. → Sous la cathédrale

## La fermeture

Vous tirez chacun de votre côté. Au milieu, la bâche fait une bosse.

« Attendez. »

Elle se glisse dessous. Vous voyez ses pieds dépasser, puis le bout de son nez.

« Là, vous pouvez. »

Vous lestez la bâche avec deux grosses pierres. La petite essaie de vous aider d’une seule main.

« Vous avez oublié d’en ranger une », dites-vous.

Elle serre contre elle le caillou rond.

« Si elle arrive maintenant, on n’aura pas besoin de tout défaire. »

- Descendre dans les catacombes. → Sous la cathédrale

## Sous la cathédrale

Vous descendez sous la cathédrale. L’escalier tourne deux fois avant de déboucher dans une galerie. De chaque côté, des niches creusées dans la pierre montent jusqu’au plafond.

Quelque part sur votre gauche, on gratte le mur. Le bruit s’arrête quand vous posez le pied sur la dernière marche.

« Éléonore ? »

Une lumière apparaît au ras du sol, derrière un éboulis.

« Qui vous envoie ? »

Une voix de femme.

Vous faites un pas de côté pour mieux la voir. La lampe s’éteint.

« Votre père. »

« Il vous paie combien ? »

*solde_abandonne = 0*

« Moins que prévu si vous restez ici. »

Dans le noir, un petit rire vous répond.

« Alors vous allez être déçu. »

*solde_abandonne = 1*

« Plus rien. »

« Alors pourquoi vous êtes venu ? »

« J’ai renoncé à l’argent. J’ai pas dit à votre père que je vous laisserais ici. »

Vous entendez battre le briquet.

→ [Sept noms](05-Sept-noms.md)
