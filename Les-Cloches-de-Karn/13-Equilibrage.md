# Équilibrage des Cloches de Karn

## Essai des trois signes pour la démo

Hypothèse testée uniquement dans le [simulateur](../Waymark-Engine-main/tests/signals_balance.gd). Le jeu conserve ses règles. Les [80 séries détaillées](../Apercus/Audit-jets/Signaux-combat.csv) comprennent les dix duels actuels et six variantes. Chaque série utilise les mêmes 10 000 graines, à pleine santé, épée et armure légère, sans potion ni revanche. Force/Agilité par étape du récit, de 5/5 à 5/6, 6/6 puis 6/7.

Sur un coup puissant annoncé, trois signes équiprobables remplacent l’annonce commune. Contre un balayage, la garde riposte à pleine puissance. Seul le coup vertical conserve le +4 d’esquive. Contre une charge, toucher avec Attaque annule la réponse ennemie. Le sanglier, les deux combats de Marrek et le Sonneur servent uniquement de témoins.

Hors annonce, tous attaquent et emploient Puissante sur une ouverture, une répétition prévisible d’Attaque ou la main levée. Les stratégies du tableau ne diffèrent que sur les annonces. Hasard tire à parts égales entre garde, esquive et attaque. Lecture choisit la réponse correspondant au signe. Dans le jeu actuel, sa référence est un tiers de gardes et deux tiers d’esquives, avec garde si Marrek anticipe l’esquive.

| Victoires en % | Lecture actuelle | Essai esquive | Essai hasard | Essai lecture | Essai garde |
|---|---:|---:|---:|---:|---:|
| Péage | 88,06 | 79,24 | 83,29 | 88,95 | 93,95 |
| Pillards | 84,70 | 76,99 | 78,76 | 85,49 | 88,81 |
| Loups | 82,28 | 71,20 | 76,03 | 83,40 | 89,98 |
| Garde du manoir | 83,65 | 75,82 | 75,31 | 84,20 | 84,97 |
| Patrouille | 75,13 | 61,69 | 67,36 | 75,90 | 81,88 |
| Chasseuse | 75,91 | 65,58 | 69,31 | 77,59 | 81,34 |

La lecture gagne de 0,55 à 1,68 point par rapport à sa référence. L’écart avec l’esquive vient surtout de la perte du +4 sur deux signes sur trois. La garde systématique sur les annonces reste en tête dans les six séries, avec un écart trop faible pour conclure chez le garde du manoir. Recommandation pour la démo, conserver le système actuel.

## Essai d’esquive partielle, en attente de décision

La règle jouable reste inchangée. Le [simulateur](../Waymark-Engine-main/tests/esquive_balance.gd) teste des marges de 0 à 3. À 2, une esquive manquée de 1 ou 2 points divise les dégâts après armure par deux, arrondis au supérieur, sans riposte. Un 1 naturel reste critique.

[Résultats complets](../Apercus/Audit-jets/Esquive-partielle.csv) pour 10 000 duels par ligne, mêmes graines par essai, équipement initial, sans potion ni revanche. Force/Agilité de référence par chapitre 5/5, 5/6, 6/6 puis 6/7. Le joueur mixte répond à 60 % des puissantes, à parts égales entre garde et esquive. L’attentif répond à toutes, exploite les ouvertures et tente de casser le rythme. Les deux autres stratégies attaquent normalement et utilisent toujours la même réponse aux coups annoncés.

| Victoires | Mixte, actuel | Mixte, marge 2 | Attentif, actuel | Attentif, marge 2 | Esquive systématique, actuel | Esquive systématique, marge 2 |
|---|---:|---:|---:|---:|---:|---:|
| Péage | 81,85 % | 82,62 % | 89,24 % | 90,72 % | 84,69 % | 87,36 % |
| Patrouille | 61,78 % | 62,56 % | 76,51 % | 78,43 % | 71,66 % | 74,94 % |
| Sonneur | 50,38 % | 51,21 % | 72,90 % | 73,79 % | 59,84 % | 63,27 % |

## Le Chasseur

Une difficulté commune. Le profil de référence commence avec 35 PV, Force 5, Agilité 5, Intelligence 3, Éloquence 4 et Perception 5. Épée de valeur 4, armure légère de valeur 1. Instinct intervient dans le récit. Pour les règles de garde, d’esquive et de mort, voir [le jeu](06-Jeu.md).

| Rencontre | PV | Force | Arme | Agilité | Armure |
|---|---:|---:|---:|---:|---:|
| Sanglier | 28 | 3 | 5 | 3 | 0 |
| Péage | 30 | 3 | 5 | 4 | 0 |
| Pillards | 32 | 3 | 6 | 5 | 0 |
| Loups | 30 | 3 | 5 | 6 | 0 |
| Garde du manoir | 34 | 3 | 6 | 4 | 1 |
| Patrouille | 33 | 3 | 7 | 5 | 0 |
| Marrek, route | 32 | 3 | 6 | 5 | 1 |
| Marrek, forêt | 32 | 3 | 6 | 5 | 1 |
| Chasseuse | 35 | 3 | 6 | 6 | 1 |
| Sonneur | 42 | 4 | 7 | 6 | 0 |

## Victoires à pleine santé, en %

Le [simulateur](../Waymark-Engine-main/tests/chasseur_balance.gd) joue 10 000 duels par cellule, avec une graine fixe, l’épée et l’armure légère de départ. Aucune potion, fuite, parole ni observation du Sonneur. Un point d’écart peut relever du hasard. Le [comparateur](../Apercus/Audit-jets/Caracteristiques-de-Karn.html) permet de changer les points de progression.

- **Attaque** systématique, même devant une attaque puissante.
- **Garde** ou **Esquive** sur 60 % des annonces, attaque simple sinon.
- **Simple** combine à parts égales la garde et l’esquive sur 60 % des annonces.
- **Attentif** répond à chaque annonce. Il alterne les gestes pour éviter le malus de Marrek, remplace une troisième attaque par une Puissante et une troisième esquive par une défense. Il tente une Puissante quand le Sonneur lève sa quatrième main. Sur un coup normal, il exploite chaque ouverture avec une Puissante. Un coup puissant ne peut jamais suivre un autre coup puissant.

Progression de référence en fin de chapitre I, Agilité et Perception. Au chapitre II, Force et Éloquence. Au chapitre III, Agilité et Intelligence. Le chasseur a 35 PV aux chapitres I et II, puis 38 aux chapitres III et IV. Pour isoler la surprise en forêt, la ligne correspondante remplace le point de Perception par un point d’Intelligence. À Perception 6, les résultats en forêt sont ceux de la route.

| Rencontre | Attaque | Garde | Esquive | Simple | Cible simple | Attentif | Simple sans progression |
|---|---:|---:|---:|---:|---:|---:|---:|
| Sanglier | 74,0 | 89,1 | 84,4 | 87,2 | 85 | 95,3 | 87,2 |
| Péage | 71,2 | 83,5 | 79,9 | 81,5 | 80 | 89,7 | 81,5 |
| Pillards | 67,2 | 76,8 | 76,7 | 76,6 | 70–75 | 85,7 | 68,2 |
| Loups | 61,4 | 76,8 | 71,0 | 75,1 | 70–75 | 84,0 | 53,7 |
| Garde du manoir | 60,4 | 69,5 | 72,3 | 71,8 | 70–75 | 83,3 | 61,5 |
| Patrouille | 52,7 | 62,0 | 64,2 | 63,2 | 62–65 | 76,5 | 53,3 |
| Marrek, route | 53,1 | 65,4 | 70,6 | 67,2 | 67–71 | 86,1 | 53,8 |
| Marrek, forêt non repérée | 43,5 | 54,6 | 62,1 | 57,9 | 58–65 | 79,2 | 43,5 |
| Chasseuse | 59,0 | 63,4 | 69,2 | 65,1 | 54–60 | 76,7 | 29,5 |
| Sonneur | 36,6 | 49,9 | 50,4 | 50,5 | 48–50 | 73,3 | 13,5 |

Après chaque coup puissant, l’assaut suivant est normal. Aux autres assauts ordinaires, le tirage reste à 35 %. Le cycle du Sonneur est indépendant. Les cibles historiques restent visibles pour comparer les résultats. À configuration identique, la chasseuse passe de 63,6 % à 65,1 % en jeu simple, au-dessus de sa cible.

### Durée du premier essai

Chaque paire donne les résultats simple / attentif. L’éventuel coup d’initiative de l’adversaire précède le premier choix et ne compte pas comme un assaut supplémentaire.

| Rencontre | Assauts moyens | Trois assauts ou moins (%) |
|---|---:|---:|
| Sanglier | 4,44 / 3,77 | 16,5 / 54,2 |
| Péage | 4,74 / 4,60 | 13,3 / 19,6 |
| Pillards | 4,64 / 4,51 | 14,5 / 20,7 |
| Loups | 4,87 / 4,77 | 12,4 / 17,1 |
| Garde du manoir | 5,36 / 5,21 | 5,7 / 5,8 |
| Patrouille | 4,70 / 4,67 | 17,1 / 13,4 |
| Marrek, route | 5,30 / 4,68 | 10,2 / 23,7 |
| Marrek, forêt non repérée | 4,94 / 4,47 | 16,4 / 27,3 |
| Chasseuse | 5,15 / 5,13 | 9,0 / 7,9 |
| Sonneur | 5,05 / 5,24 | 16,0 / 9,8 |

### Revanche du Sonneur

[Mesures complètes](../Apercus/Audit-jets/Revanche-du-Sonneur.csv) sur 4 000 essais indépendants par cas, avec ouverture. Chaque cellule donne les victoires simple / attentif en pourcentage. Épée de départ, sans observation, Force 6 et Agilité 7. Le test à 10 PV est théorique, le repos du chapitre III rend déjà la moitié des PV maximum. Les légers écarts avec le tableau principal tiennent à la taille de l’échantillon.

| PV sur 38 | Premier essai | +1 en jeu | +2 simulé | +3 simulé |
|---|---:|---:|---:|---:|
| 38 | 51,8 / 73,3 | 56,3 / 79,5 | 61,4 / 84,4 | 66,2 / 88,3 |
| 29 | 32,4 / 55,3 | 36,2 / 61,8 | 40,3 / 66,8 | 46,6 / 72,8 |
| 19 | 14,3 / 28,8 | 16,9 / 33,5 | 18,3 / 36,9 | 21,4 / 41,9 |
| 10 | 2,6 / 8,0 | 3,1 / 9,4 | 3,9 / 10,4 | 4,3 / 11,4 |

La revanche reste à +1 dès le deuxième essai. À pleine santé, le joueur attentif atteint 79,5 % avec ce bonus et 84,4 % avec +2. Le joueur patient attend une ouverture au lieu de tenter l’interruption. Sans revanche, il gagne 67,4 % des duels contre 73,3 % en tentant l’interruption. À 19 PV, les taux passent à 25,3 % et 28,8 %. Une Puissante réussie pendant le signal supprime la riposte du tour et rend le coup suivant normal.

```sh
godot --headless --script res://tests/chasseur_balance.gd -- revanche
```
Les anciennes cibles du joueur attentif étaient de 81 à 82 % sur la route, de 71 à 73 % en forêt sans détection et de 57 à 58 % face au Sonneur. Les valeurs d’adversaires sont fixes. Les résultats dépendent du nombre de coups nécessaires pour finir le duel. Contre la chasseuse, Force 7 et Agilité 5 donnent 56,0 % en jeu simple, contre 65,1 % avec 6 dans les deux. Face au Sonneur, Force 8 et Agilité 5 donnent 48,7 % en jeu simple et 66,4 % en jeu attentif. Avec Force 7 et Agilité 6, ces chiffres passent à 53,8 % et 71,3 %.

## Combats successifs

Les chances indiquent la part des 10 000 départs où le chasseur gagne **tous** les duels du parcours en jeu simple. Une défaite met fin à la mesure même quand l’histoire continue. Les PV moyens avant le dernier duel concernent uniquement ceux qui y arrivent victorieux. Une potion rend jusqu’à 15 PV dans la fiche juste avant ce dernier duel. Chaque paire utilise les mêmes tirages. Le soin facultatif d’Ysilde après les loups rend tous les PV. Au jour 5, le chasseur part à pleine santé.

| Parcours | PV avant le dernier sans / avec potion | Sans potion | Avec potion |
|---|---:|---:|---:|
| Garde puis patrouille | 15,8 / 28,6 | 17,4 % | 34,5 % |
| Loups puis garde puis patrouille, sans Ysilde | 10,5 / 25,0 | 2,9 % | 8,9 % |
| Même trajet avec Ysilde | 15,6 / 28,4 | 12,9 % | 25,6 % |
| Marrek puis chasseuse, route ou embuscade repérée | 18,2 / 31,0 | 16,2 % | 33,6 % |
| Marrek puis chasseuse, embuscade subie | 16,0 / 29,6 | 11,8 % | 27,9 % |

Le sanglier laisse 12 PV en cas de défaite. Ensuite, la défaite devient mortelle à 8 PV sur 35 ou 9 sur 38, et l’est toujours face au Sonneur.

Depuis le dossier Godot, lancer les mesures de référence, la forêt sans détection, les valeurs initiales et les séries.

```sh
godot --headless --script res://tests/chasseur_balance.gd -- agilite,perception force,eloquence agilite,intelligence
godot --headless --script res://tests/chasseur_balance.gd -- agilite,intelligence force,eloquence agilite,intelligence
godot --headless --script res://tests/chasseur_balance.gd
godot --headless --script res://tests/chasseur_balance.gd -- chaines
```

Le fichier `13-Resultats-combats.csv` est périmé. Il conserve les essais des anciennes spécialisations.

## Budget avant le manoir

Sur l’avance de 50 couronnes, Berthe encaisse immédiatement les deux nuits. Il reste 40 couronnes sans repas et 37 avec le ragoût. À la forge, le prix reste valable jusqu’au souper. Le solde de 150 couronnes arrive trop tard pour financer les achats.

| Parcours avec le ragoût | Calcul | Reste |
|---|---:|---:|
| Trois potions | 37 − 36 | 1 |
| Deux commandes sauvées, négociation réussie | 37 − 37 | 0 |
| Négociation critique sans remise | 37 − 35 | 2 |
| Caisse gardée, négociation ratée sans remise | 37 + 24 − 60 | 1 |
| Caisse gardée, épée négociée avec remise et deux potions | 37 + 24 − 37 − 24 | 0 |
| Épée à 37 puis prime des loups dépensée chez Ysilde | 37 − 37 + 12 − 12 | 0 |

La prime des deux loups permet d’acheter la dernière potion au gué si elle n’a pas été achetée le matin. On peut aussi conserver huit couronnes pour la patrouille. La limite reste de trois potions sur soi.
## Première séance de jeu à chronométrer

Relever le temps passé au jour 2, le premier combat rencontré et les choix payants refusés faute d’argent. Essayer un parcours direct, un diplomatique et un exploratoire. Pour chaque rencontre, noter les actions, le résultat, les PV avant et après, les potions et les options pacifiques repérées. Viser quatre à sept actions pour un combat ordinaire, puis examiner les valeurs extrêmes selon la progression. Durées à vérifier en partie complète, de 2 à 3 heures en ligne directe, 3 à 4 heures pour une première partie classique et 4 à 5 heures en exploration approfondie.
