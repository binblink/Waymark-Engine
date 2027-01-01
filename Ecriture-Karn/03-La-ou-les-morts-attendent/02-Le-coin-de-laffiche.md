# Là où les morts attendent · Le coin de l’affiche

[Les oignons](01-Les-oignons.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/jour_cinq.json) · [La tête mise à prix](../../Les-Cloches-de-Karn/12-Quetes-annexes.md)

III.04, matin du jour 5. Après les écuries, le barbu a déjà remis ses gants. Le détour reste facultatif.

## Le coin de l’affiche

« Hé ! Là-haut ! Vous pouvez descendre ? »

Un homme assis dans les cailloux, juste en dessous de vous, vous fait de grands signes. Sa jambe droite part de travers. Un autre, à genoux, lui cale deux bouts de bois le long du mollet.

Une femme à l’écharpe bleue tient la pointe de son épée sous le menton du second.

« Elle veut l’emmener ! crie le blessé. J’aimerais bien qu’il finisse ! »

Au départ du lacet, un vieil avis de recherche pend à un pin. Vingt couronnes pour un déserteur. Le nez cassé, la barbe en pointe. Vous levez les yeux du portrait.

À cette distance, vous auriez aussi tiré votre épée.

*passage_ecuries = 1*

Le barbu a déjà remis ses gants. Une bande de toile pend de l’attelle.

*passage_ecuries = 0*

Le barbu a les mains nues. Il tend le bras vers ses gants.

- *passage_ecuries = 1* · Examiner l’avis. → perception 18 · Instinct +2 · réussite, Le signalement · échec, Trop tard
- *passage_ecuries = 0* · Observer ses mains. → perception 15 · Instinct +2 · réussite, La main droite · échec, Trop tard
- Descendre. → Dix couronnes · *preuve_ravin = aucune*
- Poursuivre vers Karn. → La brèche · *sort_ravin = ignore*

## Le signalement

Un coin est resté collé à l’écorce. Vous le dépliez du bout de l’ongle.

Signe particulier. Index de la main droite perdu au siège de Valcreux.

En bas, la femme vous a repéré.

« Si vous cherchez le prix, c’est écrit en gros ! »

- Descendre. → Dix couronnes · *preuve_ravin = avis*
- Poursuivre vers Karn. → La brèche · *sort_ravin = ignore*

## La main droite

Le blessé agrippe la manche de son compagnon. Le barbu lui desserre les doigts un à un. Vous voyez très bien sa main droite.

Cinq doigts. Un bout de toile rouge autour de l’index.

Il enfile ses gants.

Le vent soulève le bas de l’affiche. Sous le portrait, une ligne vous saute aux yeux.

Il manque au déserteur l’index droit.

- Descendre. → Dix couronnes · *preuve_ravin = main*
- Poursuivre vers Karn. → La brèche · *sort_ravin = ignore*

## Trop tard

*passage_ecuries = 0*

Le temps de trouver un appui pour vous pencher, il a remis ses gants.

« Vous attendez qu’elle le perce ? » crie le blessé.

*passage_ecuries = 1*

Le nez cassé, la barbe en pointe, vingt couronnes. Vous regardez le barbu. C’est tout lui.

Le blessé essaie de se relever. Les deux bouts de bois glissent dans le gravier.

« Laissez-moi au moins lui attacher ça », dit le barbu.

La pointe de l’épée le suit quand il se baisse.

- Descendre. → Dix couronnes · *preuve_ravin = aucune*
- Poursuivre vers Karn. → La brèche · *sort_ravin = ignore*

## Dix couronnes

Vous descendez les lacets. Le blessé vous tend le bout de la bande.

« Tenez ça. Là, sans tirer. »

Vous voilà à genoux dans le gravier.

« Vous êtes du métier ? » demande la femme.

« Pour les jambes, non. »

Elle sort de sa poche un portrait découpé. Le même que sur le pin.

« Pour lui. Aidez-moi à lui lier les mains et on partage. Dix couronnes chacun, dès que le bailli aura vérifié que c’est le bon. »

Le barbu regarde la lame sous son menton.

« On pourrait peut-être vérifier ici ? »

- *preuve_ravin = avis* · Lui demander d’enlever son gant droit. → Le doigt de trop
- *preuve_ravin = main* · Signaler le bandage à l’index droit. → Le doigt de trop
- *preuve_ravin = aucune* · Examiner le portrait découpé. → intelligence 15 · Esprit analytique +2 · Nécessaire d’investigation +2 · réussite, La fente · échec, Trait pour trait
- *preuve_ravin = aucune* · La convaincre de le laisser partir. → eloquence 15 · réussite, Le prix du trajet · échec, Le témoin
- Vous interposer, l’épée à la main. (Combat · fuite possible) → Entre collègues
- Accepter le marché. → Le nœud

## Le doigt de trop

*preuve_ravin = avis*

« Enlevez votre gant droit, dites-vous au barbu. »

*preuve_ravin = main*

« Vous avez un bandage à l’index droit, dites-vous au barbu. Montrez-lui. »

Il retire le gant avec les dents et remue l’index.

« Votre déserteur a perdu l’index droit, dites-vous. C’est marqué au bas de l’avis. Le bas de votre avis, vous en avez fait quoi ? »

La chasseuse retourne le portrait.

Elle regarde la garde de son épée. Une bande de papier dépasse sous la lanière de cuir.

« La poignée avait du jeu. »

Elle rengaine.

« Vingt couronnes. J’en avais déjà dépensé la moitié. »

Elle remonte le sentier.

- Tenir la bande. → Un point d’appui

## La fente

Une ligne blanche part du col et remonte jusqu’à l’oreille. Vous l’avez déjà vue.

« Vous avez d’autres avis sur vous ? »

La chasseuse en tire deux de sa poche. Vous posez les trois portraits sur votre genou.

« Un incendiaire, un déserteur et un voleur de cochons. Ils ont tous la même cicatrice ? »

Elle se penche.

« C’est le bois de l’imprimeur qui est fendu, dites-vous. Il se sert de la même tête pour les trois. »

« Et moi qui le suis depuis deux jours. »

Elle baisse son épée.

- Vérifier le signalement sur le pin. → La vérification

## La vérification

Vous remontez jusqu’au pin et décrochez l’avis. Quand vous revenez, la chasseuse a pris votre place au bout de la bande.

Vous lisez le signalement tout haut. Le déserteur a perdu l’index droit.

Le barbu enlève son gant et lui montre le sien.

« Bon, dit-elle. Vous me dites quand je dois serrer ? »

- Aider à finir l’attelle. → Un point d’appui · *preuve_ravin = gravure*

## Trait pour trait

Vous inclinez le portrait. Le barbu penche la tête du même côté.

« Alors ? » demande la chasseuse.

Vous aimeriez bien pouvoir lui dire qu’elle se trompe.

« C’est le nez, hein ? dit le barbu. J’aurais dû le faire remettre en place. »

- La convaincre de le laisser partir. → eloquence 15 · réussite, Le prix du trajet · échec, Le témoin
- Vous interposer, l’épée à la main. (Combat · fuite possible) → Entre collègues
- Accepter le marché. → Le nœud

## Le prix du trajet

« Vous le livrez au bailli, dites-vous. Moi, je vous suis avec son ami. »

« Pourquoi ? »

« Pour qu’il explique au bailli dans quel état vous l’avez laissé. »

Le blessé se soulève sur les coudes.

« J’ai vu son visage, si ça peut aider. »

La chasseuse range son portrait et rengaine.

« Gardez les vingt couronnes. »

Elle remonte le sentier.

- Aider le barbu. → Un point d’appui

## Le témoin

« Si vous emmenez cet homme, dites-vous, vous laissez un blessé au fond d’un ravin. »

« Je le laisse avec vous. »

La chasseuse détache une corde de sa ceinture.

Le blessé vous attrape le poignet.

« Dites-moi que vous savez faire une attelle. »

- Vous interposer, l’épée à la main. (Combat · fuite possible) → Entre collègues
- Accepter le marché. → Le nœud
- La laisser l’emmener. → En haut du lacet

## Le nœud

Vous lâchez la bande, prenez la corde que vous tend la chasseuse et faites le tour des poignets du barbu.

« Pas si serré, dit-il. J’ai déjà assez mal au doigt. »

Vous desserrez la corde et lui retirez le gant droit. Il a les cinq doigts. Une bande de toile rouge entoure l’index.

« Vous avez gardé le signalement ? » demandez-vous à la chasseuse.

« Attendez. »

Elle défait la lanière autour de la poignée de son épée et déplie un bout de papier.

« Index droit manquant. »

Elle regarde la main que vous tenez.

« C’est au bailli de trancher. »

« Quoi, exactement ? » demande le barbu.

- Défaire les liens. → La corde
- La laisser partir avec lui. → En haut du lacet

## La corde

Vous défaites le nœud. La chasseuse ouvre la bouche. Vous lui mettez le bout de papier dans la main.

« Allez-y. Montrez ça au bailli. »

Elle ramasse sa corde et s’en va.

Vous tendez la main au barbu. Il se relève tout seul.

- Ramasser la bande. → Un point d’appui · *lie_ravin = 1*

## Entre collègues

*Duel non mortel contre la chasseuse de primes.*

- Victoire → Le gravier
- Fuite → Le lacet
- Défaite → Le réveil

## Le gravier

L’épée de la chasseuse tombe dans le gravier. Le blessé pose son bon pied dessus.

« Vous voulez bien lever le pied ? » demande-t-elle.

« Quand j’aurai deux jambes. »

Elle s’assied sur une pierre pour attendre.

- Aider à finir l’attelle. → Un point d’appui

## Un point d’appui

*lie_ravin = 1*

« Je peux faire quelque chose ? » demandez-vous.

« Les nœuds, ça a l’air d’aller. »

*preuve_ravin = gravure*

Le barbu ajuste les deux morceaux de bois. La chasseuse serre quand il le lui dit. Le blessé la fait recommencer deux fois.

« Ça ira ? » demande-t-elle.

Il hoche la tête. Elle repart.

*preuve_ravin ≠ gravure*

Le barbu ajuste les deux morceaux de bois. Vous passez la bande dessous et il termine l’attelle.

Vous passez un bras du blessé autour de votre cou. Le barbu le soutient de l’autre côté. Il fait trois pas sur une jambe, suspendu à vos épaules.

« On va y arriver », dit le barbu.

Au premier tournant, le blessé s’arrête.

« Vous l’avez entendue, vous ? »

« Qui ? » demandez-vous.

« Ma jambe. Je crois qu’elle est pas d’accord. »

Vous les aidez à remonter jusqu’au sentier.

- Reprendre la piste. → La brèche · *sort_ravin = sauve*

## En haut du lacet

La chasseuse pousse son prisonnier devant elle. Au premier tournant, le blessé appelle son compagnon.

« Reste assis ! lui crie le barbu. Je reviens ! »

Vous terminez l’attelle comme vous pouvez. Le temps de hisser le blessé jusqu’au pin, le sentier est vide.

« Il a dit qu’il revenait », vous dit le blessé.

Vous lui taillez une béquille dans une branche basse.

- Reprendre la piste. → La brèche · *sort_ravin = livre*

## Le réveil

Quelqu’un vous pince le lobe de l’oreille.

« Vous aussi, je vais devoir vous laisser là ? »

Le blessé a rampé jusqu’à vous. Plus haut, la chasseuse entraîne le barbu, les mains liées. Le blessé l’appelle.

Sa voix lui revient de l’autre côté du ravin.

Vous vous redressez. À vous deux, vous arrivez à fixer l’attelle et à remonter jusqu’au sentier.

- Reprendre la piste. → La brèche · *sort_ravin = defaite*

## Le lacet

Vous remontez le lacet en courant. La chasseuse ne vous suit pas.

À mi-pente, vous vous retournez. Elle a déjà passé la corde aux poignets du barbu. Le blessé appelle son compagnon.

Vous les laissez passer et redescendez aider le blessé à remonter.

- Reprendre la piste. → La brèche · *sort_ravin = fuite*

## La brèche

*sort_ravin = ignore*

Vous suivez les traces de pieds nus. Derrière vous, l’homme appelle encore deux fois.

*sort_ravin ≠ ignore*

Vous retrouvez les traces de pieds nus de l’autre côté du pin.

Au bout du sentier, entre deux sapins, vous apercevez les grandes portes de Karn. Des hommes attendent sur le parvis.

Aucune empreinte ne va jusqu’à eux.

Vous suivez la piste au ras du rempart. Derrière un éboulis, un pan de mur a cédé. Il faut se mettre de côté pour passer.

Sur une pierre, à hauteur de votre poignet, un fil de laine jaune reste accroché.

Vous revoyez le pouce de Marrek sur la feuille de service.

Deux noms pour la relève de ce matin.

- Se glisser entre les pierres. → [Une ville en plein jour](03-Une-ville-en-plein-jour.md)
