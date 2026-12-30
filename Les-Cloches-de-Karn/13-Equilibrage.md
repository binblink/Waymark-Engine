# Équilibrage des Cloches de Karn

## Le Chasseur

Une difficulté commune. Le profil de référence commence avec 35 PV, Force 5, Agilité 5, Intelligence 3, Éloquence 4 et Perception 5. Épée de valeur 4, armure légère de valeur 1. Instinct intervient dans le récit. Pour les règles de garde, d’esquive et de mort, voir [le jeu](06-Jeu.md).

| Rencontre | PV | Force | Arme | Agilité | Armure |
|---|---:|---:|---:|---:|---:|
| Sanglier | 22 | 3 | 4 | 3 | 0 |
| Péage | 24 | 3 | 4 | 4 | 0 |
| Pillards | 26 | 3 | 5 | 5 | 0 |
| Loups | 24 | 3 | 4 | 6 | 0 |
| Garde du manoir | 28 | 3 | 5 | 4 | 1 |
| Patrouille | 30 | 3 | 6 | 5 | 0 |
| Marrek, route | 32 | 3 | 6 | 5 | 1 |
| Marrek, forêt | 32 | 3 | 6 | 5 | 1 |
| Chasseuse | 32 | 3 | 6 | 6 | 1 |
| Sonneur | 36 | 4 | 7 | 6 | 0 |

## Victoires à pleine santé, en %

Le [simulateur](../Waymark-Engine-main/tests/chasseur_balance.gd) lit les rencontres du jeu et joue 10 000 duels par colonne et par rencontre avec une graine fixe. Aucune potion, fuite, parole ou amélioration de l’équipement. Quand l’adversaire ouvre le combat, son coup est normal. Le sanglier annonce sa première charge puissante après avoir laissé l’initiative au chasseur. Une garde face à un coup puissant offre une riposte à demi-dégâts si le chasseur survit. Le chasseur attaque normalement et réagit à six annonces de coup puissant sur dix en moyenne. La colonne mixte répartit ces réactions à parts égales entre garde et esquive. Les colonnes garde et esquive utilisent une seule de ces deux réponses. La première colonne mesure l’attaque systématique.

Progression de référence en fin de chapitre I, Agilité et Perception. Au chapitre II, Force et Éloquence. Au chapitre III, Agilité et Intelligence. La Perception à 6 permet de repérer l’embuscade. Le chasseur a 35 PV aux chapitres I et II, puis 38 aux chapitres III et IV.

| Rencontre | Attaque | Garde | Esquive | Mixte | Objectif | Mixte sans progression |
|---|---:|---:|---:|---:|---:|---:|
| Sanglier | 90,1 | 96,8 | 94,8 | 95,8 | 96 | 95,8 |
| Péage | 89,5 | 93,9 | 93,1 | 92,5 | 93 | 92,5 |
| Pillards | 83,2 | 88,2 | 88,5 | 87,9 | 89 | 82,6 |
| Loups | 84,2 | 90,3 | 89,2 | 89,2 | 90 | 75,8 |
| Garde du manoir | 76,6 | 87,6 | 85,4 | 87,0 | 87 | 80,5 |
| Patrouille | 64,7 | 74,1 | 75,3 | 75,8 | 76 | 67,4 |
| Marrek, route | 65,1 | 70,8 | 76,6 | 73,9 | 74 | 59,6 |
| Marrek, forêt | 65,1 | 70,8 | 76,6 | 73,9 | 74 | 48,6 |
| Chasseuse | 54,9 | 61,9 | 68,5 | 64,8 | 65 | 38,9 |
| Sonneur | 49,2 | 55,8 | 63,4 | 60,2 | 60 | 24,2 |

Depuis le dossier du projet Godot, lancer la première commande pour la progression de référence et la seconde pour isoler l’effet des valeurs initiales.

```sh
godot --headless --script res://tests/chasseur_balance.gd -- agilite,perception force,eloquence agilite,intelligence
godot --headless --script res://tests/chasseur_balance.gd
```

La progression modifie le résultat. Avec Force et Éloquence, puis Agilité et Intelligence, puis Force et Perception, la stratégie mixte donne 84,3 % contre les loups, 80,9 % contre la patrouille, 63,6 % dans l’embuscade et 60,3 % contre le Sonneur. Les taux décrivent des duels indépendants. Pour évaluer une partie, relever aussi les PV à l’entrée du combat suivant, notamment après le garde du manoir. Le sanglier laisse toujours 12 PV en cas de défaite. Ensuite, la défaite devient mortelle à 8 PV sur 35 ou 9 sur 38, et l’est toujours face au Sonneur.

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
