# Les mensonges des vivants · La nuit au gué

[Le refuge](01-Le-refuge.md) · [Les portes du village](02-Les-portes-du-village.md) · [La maison de Lise](03-La-maison-de-Lise.md) · [Sous l’église](04-Sous-l-eglise.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/gue.json)

II.08, nuit 16. Le choix du secours détermine ce que Colin écrit dans son rapport.

## La main levée

En passant devant le poste, vous cherchez la couturière des yeux.

Elle descend les marches. Un garde lui tient la porte. Il attend qu’elle soit en bas pour la refermer.

Elle vous voit et lève la main.

*choix_garcon = libre*

Son fils ira la retrouver ce soir. Il vous a demandé de ne rien lui dire.

*garcon_entendu = 1*

Vous avez encore dans l’oreille la voix qui venait de derrière la porte. Un mot de vous et elle monte à l’église. Et les gardes n’auront qu’à la suivre.

*choix_garcon = promesse*

Vous avez promis à son fils de ne rien dire. Elle irait le chercher jusque dans sa cellule.

*choix_garcon = voyage*

Son fils veut voir Constance. Sa mère irait le chercher sous l’église avant même qu’il ait pu en parler au prêtre. Vous lui avez promis de vous taire.

Vous lui faites signe que non.

*rencontre_garcon = 1 ou garcon_entendu = 1 ou ordre_detention = 1*

Cette fois, vous mentez.

Elle remonte les marches et frappe à la porte.

Vous l’entendez encore frapper au bout de la rue.

- Prendre la route du gué. → Avant la nuit

## Avant la nuit

Vous traversez le gué avant la nuit. Sur la rive, le couvercle de la caisse des lanternes est resté ouvert. Une longue corde est roulée au fond.

En haut du chemin, la porte de la cabane s’ouvre. Ysilde vous attend, une assiette à la main.

« J’ai failli manger votre part. »

Vous entrez. Elle pousse la porte du pied.

« À quoi elle sert, la corde dans la caisse ? » demandez-vous.

« À repêcher les imbéciles qui cherchent encore à traverser en bas. Le vieux pont est parti avec la crue. »

Elle vous tend l’assiette et retourne chercher la sienne.

Quand vous vous asseyez, il fait déjà nuit dehors.

- Passer à table. → Le souper

## Le souper

*rencontre_garcon = 1*

Vous dites à Ysilde que vous avez vu le fils de la couturière.

« Et comment il va ? »

*choix_garcon = libre*

« Il doit être chez sa mère, à l’heure qu’il est. »

Ysilde pose sa cuillère.

« Vous l’avez fait sortir ? »

« Il connaissait le chemin mieux que moi. »

*choix_garcon = promesse ou choix_garcon = voyage*

Vous cherchez un moment quoi lui répondre.

« Il m’a demandé combien de gens il devait laisser mourir. »

Ysilde pose sa cuillère.

*garcon_entendu = 1*

À table, vous racontez à Ysilde ce que vous avez entendu sous l’église.

« Il a demandé qui avait disparu cette nuit. Aldren lui a lu le nom de Perrine. »

« Et sa mère qui le cherche partout… »

« Mortemer a signé l’ordre de l’enfermer. Je l’ai lu. »

*ordre_detention = 1*

Vous lui montrez l’ordre copié dans votre carnet. Elle relit deux fois la signature de Mortemer.

*rencontre_garcon = 0 et garcon_entendu = 0 et ordre_detention = 0*

Vous lui parlez de la couturière qui guette toujours la relève des gardes.

« Quand je suis parti, elle frappait à la porte du poste. »

« Ils lui ont ouvert ? »

« Je sais pas. J’ai continué mon chemin. »

Vous reposez votre cuillère.

« Je l’entendais encore au bout de la rue. »

*rencontre_garcon = 1*

« Il dit que Constance est vivante. Là-haut, à Karn. Vous le saviez ? » demandez-vous.

Ysilde reprend sa cuillère.

« Oui. »

« Et Éléonore ? Elle est partie retrouver sa mère ? »

« Mangez. Ça va refroidir. »

*rencontre_garcon = 0*

« Et Éléonore, toujours rien ? » demandez-vous.

Ysilde regarde la porte.

« Si elle avait trouvé ce qu’elle cherchait, elle serait déjà revenue. »

Après le souper, elle tire la paillasse de dessous le lit et ouvre sa boîte de remèdes.

- Laisser Ysilde s’occuper de vous. (Repos et soins · Tous les PV) → Après la dernière vibration

## Après la dernière vibration

Cette nuit, vous attendez les cloches.

Vous avez posé le carnet ouvert près de votre tête. Au cas où, vous avez aussi préparé la plume.

Quand la première sonne, vous êtes encore éveillé.

La seconde fait trembler l’eau dans la cuvette.

Sur le lit, Ysilde a les yeux ouverts. Elle attend, elle aussi.

La dernière vibration s’éteint.

Vous vous souvenez de la couturière. De la toile rouge d’Aubin. Du sourire de Perrine.

Vous soufflez la bougie.

Vous ignorez depuis combien de temps vous dormez quand un cri vous réveille.

« Aubin ! Le pont n’est plus là ! »

Vous enfilez vos bottes sans les lacer et dévalez le chemin. Vous prenez la corde au passage.

En contrebas, une lanterne éclaire le pied d’un frêne. Colin est déjà dans l’eau.

Sur la rive du village, Aubin avance pieds nus sur ce qui reste du pont. Il tient une paire de souliers d’enfant à la main.

« Aubin ! » hurle Colin.

Le cordonnier fait un pas dans le vide.

- Attacher la corde. → Le vieux pont

## Le vieux pont

Vous nouez la corde au frêne. Le courant pousse Aubin de votre côté. Colin le rattrape près de la berge.

L’eau monte au menton d’Aubin. Il tient les souliers à bout de bras, au-dessus de l’eau.

- Lancer la corde à Colin. → La corde du frêne
- Entrer dans l’eau pour aider Colin. → Dans le courant
- *botte_recousue = 1* Montrer à Aubin la botte qu’il a recousue. → La couture
- Rester à couvert. → La main de Colin

## La corde du frêne

« Colin ! »

Vous lancez la corde. Il l’attrape au vol et la passe sous le bras d’Aubin.

« Tirez ! »

Vous ramenez la corde à vous, une brassée après l’autre. Colin soutient le menton du cordonnier au-dessus de l’eau.

Quand vous arrivez à portée de sa manche, Aubin vous tend quelque chose.

« Tenez-moi ça. »

Vous prenez les souliers. Ils sont presque secs.

Colin se traîne sur la berge à quatre pattes.

- Rendre les souliers à Aubin. → Les souliers d’enfant

## Dans le courant

Vous agrippez la corde et descendez dans l’eau. Le froid vous coupe le souffle.

« Prenez-le sous l’autre bras ! » crie Colin.

Vous réussissez à glisser une épaule sous celle du cordonnier. Vos pieds dérapent sur les pierres. La corde se tend.

Tous les trois, vous restez là un instant, le temps que Colin retrouve un appui.

« Maintenant ! »

Vous poussez ensemble. Aubin tombe à genoux sur la berge et serre les souliers contre lui.

- Aider Aubin à se relever. → Les souliers d’enfant

## La couture

Colin rattrape Aubin par le col. Vous arrachez votre botte gauche et la levez dans la lumière de la lanterne.

« Aubin ! Regardez ! Avec toute cette flotte, j’ai encore le pied sec ! »

Un instant, ses yeux s’arrêtent sur la couture.

« Je vous avais dit que ça tiendrait. »

Il regarde vos pieds. Puis les siens.

« Où est-ce que j’ai mis les miennes ? »

Vous lui tendez la main. Il la prend et, cette fois, quand Colin le pousse, il fait un pas vers vous.

- Le hisser sur la berge. → Les souliers d’enfant

## La main de Colin

Vous gardez la corde à la main. Dans le noir, vous n’arrivez plus à distinguer les pierres sous l’eau.

Colin empoigne le col du cordonnier. Le courant les plaque tous les deux contre ce qui reste du pont.

Le garde se rattrape à une ferrure. Vous l’entendez crier.

Il ne lâche pas.

Un genou sur la berge, puis l’autre. Il tire Aubin par la ceinture jusqu’à ce qu’ils soient tous les deux hors de l’eau.

Quand Colin ouvre enfin la main, du sang lui coule entre les doigts.

- Sortir de l’ombre. → Les souliers d’enfant

## Les souliers d’enfant

*secours_gue = corde*

Aubin reprend les souliers et les essuie avec sa chemise trempée.

*secours_gue = botte*

Vous renfilez votre botte. Aubin ne vous regarde déjà plus.

*secours_gue = eau*

Aubin s’appuie sur votre bras pour se remettre debout.

*secours_gue = retrait*

Colin vous voit enfin. Il enroule son mouchoir autour de sa main sans rien dire.

Aubin passe devant la caisse des lanternes et prend le sentier de la lisière.

Colin le rattrape par la manche.

« Aubin, attendez ! »

La couture lâche.

Le cordonnier continue de marcher.

*anselme = escorte*

« J’en ai déjà ramené un chez lui, dites-vous. Anselme. J’ai même attendu qu’il ferme à clé. »

« Et alors ? »

« Il est reparti. »

Vous regardez la corde au pied du frêne.

« On pourrait l’attacher », dites-vous.

« Et le détacher quand ? »

Colin regarde le morceau de chemise dans sa main.

« On en a gardé un au poste, au début. Deux jours. Il a rien mangé. Rien bu. Il s’est cassé les mains sur la porte. »

« Vous l’avez laissé sortir ? »

« C’est ce qui est marqué dans le registre. »

« Vous étiez pas là ? »

« Si. C’est mon écriture. »

→ À la lisière

## À la lisière

Vous empoignez la lanterne et partez en courant. Colin vous suit.

À l’entrée du bois, vous apercevez le dos blanc de la chemise d’Aubin. Il marche dans le noir aussi vite que sur la place en plein jour.

*bottes_vues = 1*

C’est le sentier des bergers. Vous repensez aux trois bottes sur l’établi, aux trous dans le cuir.

Le sentier se divise autour d’un gros rocher. Vous prenez à droite, Colin à gauche.

De l’autre côté, vous tombez nez à nez.

« Vous l’avez vu ? » demande Colin.

Vous secouez la tête.

Vous revenez au rocher. Vous fouillez les fourrés, la lanterne au ras du sol. Deux fois, vous croyez entendre ses pas. Deux fois, c’est Colin.

Il tremble tellement qu’il n’arrive plus à boutonner sa veste.

« Venez. On va vous mettre au chaud. »

→ Le rapport

## Le rapport

*aide_colin = 1*

Chez Ysilde, Colin étale une feuille sur la table.

« Votre nom, ça s’écrit comment ? »

Vous le lui écrivez dans la marge.

« Le capitaine voudra savoir qui m’a aidé. »

*aide_colin = 0*

Ysilde retire un éclat de fer de la paume de Colin. Il serre les dents pendant qu’elle le soigne.

« Vous allez mettre quoi dans votre rapport ? » demandez-vous.

« Que je l’ai sorti de l’eau. »

Il vous regarde.

« C’est ce qui s’est passé. »

Colin écrit le nom d’Aubin tout en haut de la feuille.

« Vous me prêtez votre plume ? » demande Ysilde.

Elle prend un carré de papier sous le mortier.

« Dites-moi quelque chose sur lui. »

« Il était cordonnier », répond Colin.

« Ça, je le sais. Dites-moi quelque chose sur lui. »

- Raconter à Ysilde un souvenir d’Aubin. → La seizième fiche
- Laisser Colin lui répondre. → La seizième fiche

## La seizième fiche

*Vous répondez, bottes_vues = 1*

« Il m’a montré trois bottes, dites-vous. Il a payé un sou pour les trois. Deux pieds gauches et un droit. »

*Vous répondez, bottes_vues = 0*

« Il était toujours en face de Lise, dites-vous. Sous la toile rouge. »

*Vous laissez Colin répondre*

Vous vous tournez vers Colin.

« Vous le connaissez depuis plus longtemps que moi. »

Il fait rouler la plume entre ses doigts. Ysilde lui tend la main. Il la lui rend.

*Dans les deux cas*

Colin sourit.

« Quand j’étais gosse, il me faisait essayer les deux chaussures, même si on lui en apportait qu’une à réparer. »

« Pourquoi ? »

« Il disait qu’il voulait pas faire de jalouse. »

Ysilde note l’histoire des chaussures et épingle la seizième fiche au mur.

Vous retrouvez la fiche de Perrine. Les trois mots ajoutés ce matin sont toujours là.

Vous vous souvenez d’avoir vu Ysilde les écrire.

Cette fois, vous n’avez pas besoin du carnet.

- Dormir un peu avant le jour. → [Seize](06-Avant-les-grilles.md#seize)
