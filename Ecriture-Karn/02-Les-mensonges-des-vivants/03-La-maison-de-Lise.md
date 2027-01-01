# Les mensonges des vivants · La maison de Lise

[Le refuge](01-Le-refuge.md) · [Les portes du village](02-Les-portes-du-village.md) · [Sous l’église](04-Sous-l-eglise.md) · [La nuit au gué](05-La-nuit-au-gue.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/malle.json)

II.05, jour 3. Une seule occasion de sauver la malle au retour de chez Ysilde.

## La relève

Au pied des marches, la couturière attend la relève.

Elle vous aperçoit et lève la main.

Vous lui faites signe que non. Vous détestez déjà ce geste.

Elle reprend sa place.

## Le perron de Lise

Derrière les étals jaunes, deux hommes descendent une malle. L’un trébuche. Une bourse apparaît entre deux chemises.

« Doucement ! » crie un vieux à sa fenêtre.

« À qui est la malle ? »

« À la boulangère. Elle vit là. »

Le deuxième porteur essaie de fermer la porte du pied.

- Vous arrêter devant la maison de Lise. → Les déménageurs
- Poursuivre votre chemin. (Les deux hommes repartiront avec la malle.) → Brumeval, jour 3

## Les déménageurs

*peage ≠ libre et peage ≠ defaite*

L’homme aux cheveux bouclés vous sourit.

« Un coup de main, l’ami ? »

*peage = defaite*

Vous reconnaissez les deux hommes du péage. Le bouclé aussi vous a reconnu.

« Tiens. Le type du fossé. »

« Vous me devez de l’argent. »

« On peut en reparler quand on aura posé ça ? »

*peage = libre et fin_peage ≠ soin et fin_peage ≠ dispute et fin_peage ≠ 0 et caisse_peage ≠ gardee*

Vous reconnaissez le frère de l’homme au bonnet jaune et celui qui surveillait les pâtures.

« Ah, non », dit le premier.

« Quoi ? »

« Le type du péage. »

L’homme aux cheveux bouclés se retourne.

« Celui qui nous a mis au chômage ? »

*peage = libre et fin_peage = 0 et caisse_peage ≠ gardee*

Vous reconnaissez les deux hommes du péage qui accompagnaient le chef. Le bouclé vous a reconnu aussi.

*fin_peage = soin*

« Comment va la main de votre frère ? »

Les deux hommes du péage s’arrêtent.

« Mieux, merci. »

Son complice aux cheveux bouclés se racle la gorge.

« On peut vous expliquer. »

« J’espérais bien. »

*fin_peage = dispute et caisse_peage ≠ gardee*

Vous reconnaissez les deux hommes du péage qui accompagnaient le chef.

« C’est lui, dit le frère du chef. Celui qui m’a fait croire que mon frère me volait. »

Son complice aux cheveux bouclés soupire.

« Tu veux vraiment qu’on en reparle ? »

*caisse_peage = gardee*

Vous reconnaissez les deux hommes du péage. Le frère du chef donne un coup de coude au bouclé.

« Tiens. Celui qui a gardé notre caisse. »

Vous posez la main sur le couvercle.

« Où vous allez avec ça ? »

« La dame est partie, dit le bouclé. On porte ses affaires à sa sœur. »

Un manche de bois blanc dépasse du linge. À la fenêtre, le vieux attend votre réaction.

- « Et comment elle s’appelle, la dame ? » → Le voisin
- *tampon_lise = 1* Demander au voisin de vérifier le tampon. → Le grain manquant
- Leur barrer le passage. → La dernière marche
- Les laisser partir. → Brumeval, jour 3

## Le voisin

« C’est justement ça, dit le bouclé. On cherche son nom depuis ce matin. Vous savez comment ça se passe, ces jours-ci. »

Le vieux hoche la tête.

« Il se pourrait bien que j’aie oublié son nom. »

Vous le reconnaissez. Hier matin, vous étiez juste derrière lui à l’étal de Lise.

« Vous lui avez pris quoi, hier ? » demandez-vous.

« Deux miches. »

« Et aujourd’hui ? »

« Rien. Elle est encore au fournil. »

Il regarde la malle.

« Dites donc… »

- *tampon_lise = 1* Lui faire vérifier le tampon de Lise. → Le grain manquant
- Leur barrer le passage. → La dernière marche
- Les laisser partir. → Brumeval, jour 3

## Le grain manquant

« Vous avez encore du pain d’hier ? » demandez-vous au voisin.

Il disparaît de la fenêtre et revient avec un quignon.

Vous tirez le manche en bois blanc de la malle.

« Regardez l’épi sur la croûte. Il manque un grain. »

Vous retournez le tampon. Le vieux se penche.

« La même dent en moins. Bougez pas, je vais chercher Lise au fournil. »

Les deux hommes posent la malle avec beaucoup de précaution.

Pour le reste du trajet, ils se mettent à courir.

- Rapporter la malle au fournil. → Le fournil

## La dernière marche

Vous vous plantez au pied du perron.

« Posez ça. »

*caisse_peage = gardee*

« Vous avez gardé nos vingt-quatre couronnes, et c’est nous les voleurs ? » réplique le frère du chef.

L’homme du bas recule encore d’un pas. Vous voyez sa main glisser sous le couvercle, tout près de la bourse.

« Faudrait vous décider, dit le bouclé. Vous aidez ou vous nous laissez passer ? »

La dernière marche est haute. Pour la descendre, ils vont devoir soulever la malle ensemble.

- « Vous tenez à vos doigts ? » → force 12 · réussite, Le seuil · échec, Les couteaux
- Tirer la malle quand ils la soulèvent. → agilite 12 · réussite, Le seuil · échec, La bourse
- Appeler la garde. → La bourse
- Dégainer · dialogue possible → Les pillards
- Vous écarter. → Brumeval, jour 3

## Les couteaux

La malle tombe sur les pavés. Vous retirez votre pied juste à temps.

Les deux hommes ont maintenant les mains libres.

Un couteau apparaît. Puis un deuxième.

« Et vous, aux vôtres ? » demande le bouclé.

Vous entendez un volet claquer derrière vous. Les gardes sont à l’autre bout de la place, à portée de voix.

- Appeler la garde. → La bourse
- Dégainer · dialogue possible → Les pillards
- Les laisser reprendre la malle. → Brumeval, jour 3

## Le seuil

La malle bascule de votre côté. Vous la retenez contre votre hanche.

Sur le perron, les deux hommes hésitent encore.

« Je suis là ! » crie le voisin.

Il est sorti dans la rue avec un tisonnier. Il le tient à deux mains, comme une lance.

Pour les deux autres, ça suffit.

« C’est lourd ? » demande le vieux en les regardant filer.

« Prenez donc l’autre bout. »

- Rapporter la malle au fournil. → Le fournil

## La bourse

*garde_criee = 0*

Vous tirez trop tôt. Le coin de la malle heurte la marche et la poignée vous échappe.

*garde_criee = 1*

« La garde ! Deux voleurs devant chez Lise ! »

Le bouclé se sauve le premier. Son complice lui emboîte le pas avec quelque chose de serré contre sa poitrine.

Le couvercle de la malle est grand ouvert.

Deux chemises, un tablier propre et un tampon de bois blanc. La bourse a disparu.

« Je peux vous aider à porter ça », propose le voisin.

Il vous montre le fournil, de l’autre côté de la place.

- Prévenir Lise du vol de la bourse. → Le fournil

## Les pillards

*Combat non mortel contre deux pillards.*

- Victoire ou accord → La malle intacte
- Fuite → La fuite
- Défaite → Sur les pavés

## La malle intacte

La rue est libre. Vous rengainez.

Le vieux traverse la ruelle. Il s’accroupit devant la malle et ramasse la bourse, tombée sur le seuil.

« Vous avez vu ça ? » vous demande-t-il.

Une longue rayure traverse le couvercle.

« C’est vous qui allez expliquer ça à Lise. »

Il vous tend la bourse.

« Moi, je porterai le côté lourd. »

- Rapporter la malle à Lise. → Le fournil

## La fuite

Vous vous repliez jusqu’à la place. Lorsque vous revenez avec le voisin, la ruelle est déserte.

Il reste une chemise sur le perron. Plus de malle.

« Je vais prévenir Lise », dit le vieux.

Il ramasse la chemise et la plie soigneusement avant de partir pour le fournil.

La porte de la maison est toujours ouverte. Vous tirez le battant derrière vous.

- Revenir sur la place. → Brumeval, jour 3

## Sur les pavés

Le voisin vous aide à vous relever. Le goût du sang vous reste dans la bouche.

Il reste une chemise sur le perron. Plus de malle.

« Je vais prévenir Lise », dit le vieux.

Il ramasse la chemise et la plie soigneusement avant de partir pour le fournil.

La porte de la maison est toujours ouverte. Vous tirez le battant derrière vous.

- Revenir sur la place. → Brumeval, jour 3

## Le fournil

Lise sort une fournée. Elle vous indique un coin libre avec sa pelle.

« Posez-la là, je suis à vous dans… »

Elle repose la pelle.

« C’est ma malle. »

*malle_lise = intacte*

« Deux hommes allaient la livrer à votre sœur. »

« À pied, avec tout ça ? »

« Ils avaient l’air pressés. »

Lise vérifie le contenu de la bourse. Tout y est.

*malle_lise = bourse*

« Deux hommes l’emportaient. J’ai récupéré la malle, mais ils ont pris votre bourse. »

Lise soulève le linge, regarde au fond puis s’assoit sur le couvercle.

« Il me reste de quoi payer la voiture. C’est déjà ça. »

*peage = libre ou peage = defaite*

« Je les connais, dites-vous. Deux des types qui faisaient payer le passage sur la route du sud. »

Lise regarde du côté du poste.

« Je vais en toucher un mot à la garde. »

Elle prend le tampon et passe une ficelle dans le manche.

« Ça, je le garde sur moi. Le reste ira chez ma voisine jusqu’à demain. »

Elle noue la ficelle autour de son poignet.

- Ouvrir le carnet à la page de Brumeval. → Brumeval, jour 3
