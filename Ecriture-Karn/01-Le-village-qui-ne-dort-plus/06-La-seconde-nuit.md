# Le village qui ne dort plus · La seconde nuit

[La place du marché](03-Le-marche.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/seconde_nuit.json) · [Le réveil dans la bible](../../Les-Cloches-de-Karn/09-Refuge.md)

La visite de l’église et celle du cimetière ouvrent le retour au Sanglier. La confirmation permet de rester sur la place. Colin reste disponible si la leçon a été déclinée. Le retour du péage et les commandes de la forge dépendent des [détours joués](Detours-jour-2.md).

**Hors scène.** Après la promesse, Perrine explique la protection de la cabane. Le chasseur prend sa note. L’appel 15 lui enlève ce seul échange et le souvenir d’avoir écrit. Le billet reste consultable dans la fiche à partir du réveil. Aucun objet ne change de mains.

## La dernière tournée

*Première visite*

Les muletiers rentrent leurs bêtes à l’écurie. L’un d’eux vous frôle avec une brassée de foin.

« Laissez-moi passer, je voudrais dormir un peu. On part à l’aube. »

Vous avez passé une partie de l’après-midi à interroger les cochers. Aucun n’a pris de jeune femme seule à Brumeval ces derniers jours.

Berthe ouvre les volets de la salle pour secouer une nappe. Elle vous aperçoit.

« {nom} ! Vous venez ? On vous garde une place. »

*Retour après être resté sur la place*

Les portes de l’écurie sont fermées. Derrière les vitres du Sanglier, Berthe pose un bol à la place qu’elle vous a gardée.

*exercice_colin = 0*

Si vous rentrez maintenant, il sera trop tard pour la leçon avec Colin.

*peage = 0*

Les hommes du péage vont quitter la route.

*Si le moulin reste à visiter*

La forge et le moulin vont fermer.

*Sinon*

La forge ferme à l’heure du souper.

- Rentrer au Sanglier pour la soirée. → Les lunettes
- Rester sur la place. → La carte

## Les lunettes

*peage = libre et caisse_peage = 0*

Un tonneau de sel encombre l’entrée du Sanglier. Berthe le fait rouler contre le mur.

« Le marchand m’a dit à qui je le devais. Merci. »

*caisse_peage = gardee*

Un tonneau de sel encombre l’entrée du Sanglier. Berthe le fait rouler contre le mur.

« Le marchand dit que la route est libre. »

« C’est vrai. »

« Il dit aussi que ça a coûté vingt-quatre couronnes. »

*caisse_peage = rendue*

Un tonneau de sel encombre l’entrée du Sanglier. Berthe le fait rouler contre le mur.

« Le marchand m’a dit que vous aviez rendu l’argent aux familles. »

Elle vous essuie une trace de sel sur la manche.

« Vous avez bien fait. »

*peage = couple*

À la place du couple, près du feu, il ne reste qu’une ficelle de chanvre et les miettes du dernier repas. Les autres voitures attendent encore.

*peage = patures*

Près du feu, Berthe balaie la place du couple.

« Un pré entier labouré en une journée, dit-elle. Vous auriez dû demander un salaire au fermier. »

*peage = bloque ou peage = defaite*

Le couple est rentré. La femme vous voit chercher une place et pousse vers vous la chaise qu’elle vous refusait hier.

Berthe tire un tabouret à la table des habitués. Le même qu’hier, au même endroit.

Vous n’avez pas encore eu le temps de vous asseoir qu’une femme vous met un paquet dans les mains.

« C’est pour Germain. »

« Je l’ai pas retrouvé, madame. »

« Je sais. C’est ses lunettes. Il les a laissées sur le rebord de la fenêtre. Il voit rien de près sans elles. »

Vous jetez un coup d’œil à Berthe.

« C’est sa femme », vous dit-elle.

La femme du charpentier reprend le paquet. Elle défait le nœud, vérifie que les lunettes sont bien dedans et le refait.

« J’ai repris les coudes de sa chemise de nuit avec mon tablier à carreaux bleus. Si vous le voyez, dites-lui que j’ai ses lunettes. »

« Je lui dirai. »

Elle s’éloigne. Un homme attend déjà derrière elle, son bonnet à la main.

→ Le retour de Perrine

## Le retour de Perrine

Quand le dernier s’en va, votre voisin a fini votre pain.

« Vous en vouliez encore ? » demande-t-il.

Perrine, qui vient d’arriver, prend un morceau dans la corbeille du voisin et vous le tend.

« Vous avez trouvé la couturière ? » demande-t-elle.

« Oui. Et j’ai parlé au prêtre. »

« Ah. »

Elle tire sa chaise près de la fenêtre.

« Vous devinez ce qu’il m’a dit ? » demandez-vous.

« Sur le garçon ? Rien. À sa mère non plus. »

Perrine pose sa sacoche sur la table. Une feuille de sauge est restée prise dans la boucle.

« Je reviens de chez Ysilde. La couturière y est passée avant moi. »

- « C’est qui, Ysilde ? » → La cabane
- « Vous portiez aussi le courrier d’Éléonore ? » → La cabane

## La cabane

*question_courrier = 1*

« Si quelqu’un me demandait à voir votre contrat, vous voudriez que je lui montre ? » demande Perrine.

« Ça dépend. Vous l’avez ? »

Elle vous laisse vérifier la poche de votre manteau avant de reprendre.

« Ysilde, c’est l’herboriste. Si vous voulez lui parler, je peux vous dire où elle habite. »

*question_courrier = 0*

« C’est elle qui soigne les gens d’ici, dit Perrine. Quand mon père s’est coupé la main, elle l’a recousu sur la table de la cuisine. J’ai tenu la lampe. »

« Elle soigne aussi les gens qui perdent la mémoire ? » demandez-vous.

« Faudra lui demander. Vous passez le gué, vous suivez le chemin jusqu’à la lisière. C’est la seule cabane. »

Vous tirez le carnet de votre poche. Pour faire de la place, vous déplacez votre chope.

Perrine vous la prend des mains juste avant que le fond touche le cuir.

« Promettez-moi une chose, {nom}. Jamais votre verre sur ma sacoche. »

- « Promis. J’ai pas fait attention. » → La promesse
- « Promis. Sur les lettres, je peux ? » → La promesse

## La promesse

*ton_perrine = franc*

« C’est ce qu’on me dit chaque fois que je dois faire sécher une lettre », répond Perrine.

*ton_perrine = moqueur*

« Allez-y, répond Perrine. La prochaine qui arrive pour vous, je vous la sers à la louche. »

Elle lève la chope pour vous montrer le fond mouillé.

« Regardez. Ça traverse la couture. La dernière fois, j’ai dû retourner dans trois fermes pour faire réécrire trois lettres. »

« L’encre avait coulé ? »

« Il restait un mot sur la première. Regrets. J’ai fait les six lieues du retour en me demandant si le type avait perdu son père ou raté une vente. »

« Alors ? »

« On lui refusait la main de la fille. »

Elle essuie le fond de la chope avec sa manche.

« Alors je compte sur vous. »

« Vous avez ma parole, Perrine. »

Perrine vous rend votre chope. Vous la posez sur la table. Elle attend que vous ayez retiré la main pour rapprocher sa sacoche.

→ De ma propre main

## De ma propre main

Vous ouvrez les yeux.

Il fait noir.

Quelque chose vous a réveillé.

Les cloches.

Vous vous redressez et attendez que la dernière vibration s’éteigne.

Vous rallumez la bougie.

Sur la table, à côté du lit, votre carnet est ouvert à la dernière page.

Vous approchez la flamme.

Votre écriture.

Vous en êtes certain.

Pourtant, vous n’avez aucun souvenir d’avoir écrit ces quelques lignes.

Demain, dormir chez Ysilde.

Les cloches n’y prennent pas les souvenirs.

C’est Perrine qui me l’a dit.

Vous relisez la dernière phrase.

Puis une troisième fois.

Vous refermez lentement le carnet.

« Merde. »

→ Le corps et l’esprit

## Le corps et l’esprit

Fin du chapitre I. Le joueur attribue un point physique et un point mental sans dépasser dix par caractéristique. La validation consomme la nuit déjà payée et applique le repos sur les PV maximum mis à jour.

- Continuer. → Chapitre II · Le rond de bière

## Chapitre II · Le rond de bière

*fer = gonds*

Dans la maison d’à côté, une porte s’ouvre, se ferme, se rouvre. Les gonds neufs ne grincent pas.

*fer = fers*

Dans la rue, les fers neufs des mules claquent sur les pavés.

*fer = deux*

Les fers neufs des mules claquent sur les pavés. À côté, la porte s’ouvre et se ferme sans un grincement. Les gonds aussi sont neufs.

*fer = mensonge*

Sous votre fenêtre, l’apprentie réclame sa paie devant les clients. Puis elle pose son tablier sur le seuil de la forge et s’en va.

En bas, Berthe met le couvert.

Deux bols, deux cuillères. Elle écarte la corbeille de pain pour vous faire de la place et pose sa chope sur la sacoche de Perrine.

Vous reconnaissez la boucle, la couture de travers et la petite feuille de sauge, toujours coincée sous la lanière.

Vous revoyez très bien Perrine, sa manche autour de votre chope. Vous pourriez répéter votre promesse mot pour mot. Mais quand est-ce qu’elle vous a dit de dormir chez Ysilde ?

Berthe va chercher du pain. Une goutte descend le long de la chope.

- Retirer la chope vous-même. → Le couvert
- « Berthe, enlevez votre chope, s’il vous plaît. » → Le couvert

## Le couvert

*bert_retire_chope = 1*

« Pardon », dit Berthe.

Elle prend la chope. Un rond humide marque déjà le cuir. Elle l’essuie du bout de son tablier.

*bert_retire_chope = 0*

Vous enlevez la chope. Un rond humide marque déjà le cuir. Vous l’essuyez avec votre manche, comme Perrine hier soir.

« Perrine va vous tuer », dites-vous.

« C’est bien pour elle que j’ai mis le deuxième bol », répond Berthe.

Elle regarde la chaise vide.

« Dites, {nom}… Elle ressemble à quoi, Perrine ? »

Vous attendez la suite. Berthe a toujours la main posée sur le dossier.

« Vous l’avez servie hier soir. Elle était assise là, juste en face de moi. »

« Je sais où elle s’assoit. »

Berthe tire la chaise.

« Je sais même de quel côté elle pose sa sacoche. »

- Décrire Perrine à Berthe. → [Le rond de bière](../02-Les-mensonges-des-vivants/01-Le-refuge.md#le-rond-de-bière)
