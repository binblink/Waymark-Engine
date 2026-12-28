# Ce que coûte un combat à Brumeval

[Sommaire](README.md) · [Règles](06-Jeu.md) · [Quêtes](12-Quetes-annexes.md) · [Résultats complets](13-Resultats-combats.csv)

## Décisions pour le découpage

1. Proposer l’entraînement de Colin au jour 2, avant la sortie vers le péage. Une démonstration facultative de trois échanges suffit. La refuser ne ferme aucune option.
2. Garder aux quatre combats secondaires une issue pacifique accessible aux personnages peu armés, même après un premier revers. Prévenir avant les affrontements difficiles et indiquer les risques de capture ou de mort.
3. Conserver les valeurs actuelles pour la première version jouable. Tester en priorité les profils qui arrivent au Sonneur sans la fiole et les enchaînements de combats sans repos.
4. Conserver le prix des potions et le soin quotidien d’Ysilde. Faire apparaître les occasions d’achat avant le départ vers Karn, où elle ne pourra plus soigner le chasseur.

## Du péage à la garde de Brumeval

La difficulté est fixe. Une rencontre dangereuse pour le Diplomate doit laisser une autre voie compréhensible avant de dégainer. La défaite a des conséquences dans le récit. Conserver les différences entre profils et vérifier les combats à la suite, avec les PV réellement restants. Aucun taux de réussite uniforme à atteindre.

### Adversaires jouables

Chaque groupe partage ses PV et agit une seule fois par tour. Tous ont 3 en Force. Au péage et chez Lise, les hommes ont la même arme et la même Agilité. Les loups gardent leurs valeurs initiales.

| Rencontre | PV | Arme | Agilité | Armure | Vétéran | Bretteur | Traqueur | Diplomate et Investigateur |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Péage | 33 | 5 | 5 | 0 | 93,0 % | 89,7 % | 40,1 % | 12,5 % |
| Pillards | 26 | 5 | 5 | 0 | 98,9 / 98,3 % | 97,4 / 97,9 % | 70,4 / 69,0 % | 28,4 / 34,0 % |
| Loups | 19 | 3 | 4 | 0 | 100 / 100 % | 99,9 / 99,7 % | 97,2 / 97,4 % | 81,5 / 88,7 % |
| Garde | 20 | 4 | 3 | 1 | 100 / 100 % | 99,5 / 99,6 % | 95,7 / 91,0 % | 84,6 / 74,7 % |
| Patrouille | 30 | 6 | 5 | 0 | 90,0 / 95,4 % | 94,3 / 90,9 % | 58,4 / 45,0 % | 17,7 / 16,6 % |
| Gardes de Marrek au poste | 28 | 5 | 5 | 1 | 96,5 / 98,8 / 99,1 % | 98,5 / 96,5 / 96,8 % | 76,3 / 76,7 / 62,3 % | 36,6 / 32,2 / 40,6 % |
| Gardes de Marrek en forêt | 28 | 5 | 5 | 1 | 96,5 / 97,3 / 97,5 % | 95,9 / 93,1 / 93,1 % | 76,3 / 76,7 / 62,3 % | 36,6 / 32,2 / 29,3 % |
| Chasseuse du ravin | 28 | 6 | 6 | 1 | 87,4 / 89,6 / 95,5 % | 93,5 / 88,7 / 90,9 % | 46,0 / 58,6 / 42,9 % | 21,3 / 17,4 / 14,5 % |

Depuis le dossier du projet, lancer `godot --headless --path . --script res://tests/day_four_balance.gd`. Godot lit les scènes jouables. Chaque valeur mesure 3 000 essais à pleine santé au départ, en attaque normale, équipement initial. Le péage se joue avec les 22 points fixes. Après le chapitre I, les deux valeurs correspondent respectivement à **Force puis Agilité** comme choix physique. Dans les deux cas, le point mental va en Éloquence. Les valeurs sont arrondies.

Pour Marrek et la chasseuse, après deux chapitres, lire **Force deux fois / une de chaque / Agilité deux fois**. Les deux points mentaux vont en Éloquence. Au poste, l’Agilité départage les adversaires. En forêt, le chasseur agit en premier à partir de 6 en Perception. Le Traqueur a déjà 7. Investir en Perception peut donc modifier les résultats des autres profils. Pour isoler ces essais, ajouter `-- --jour5` à la commande.

Même après un échec en Éloquence, poser son épée permet de poursuivre sans perte de PV. Les taux ci-dessus mesurent uniquement les victoires à l’épée.

### Jour 4 · Enchaînements réussis

| Profil | Garde puis patrouille | Avec une potion entre eux | Avec persuasion sans soin | Loups puis les deux sans soin ni parole |
|---|---:|---:|---:|---:|
| Vétéran | 82,5 / 91,4 % | 89,4 / 95,2 % | 91,9 / 95,3 % | 74,1 / 86,7 % |
| Bretteur | 85,3 / 79,9 % | 93,2 / 89,8 % | 95,4 / 93,8 % | 78,1 / 65,1 % |
| Traqueur | 33,7 / 22,2 % | 51,8 / 37,2 % | 76,0 / 70,9 % | 16,3 / 11,1 % |
| Diplomate | 5,7 / 3,3 % | 12,9 / 9,3 % | 81,8 / 79,9 % | 0,9 / 0,8 % |
| Investigateur | 5,7 / 3,3 % | 12,9 / 9,3 % | 64,3 / 61,3 % | 0,9 / 0,8 % |

La colonne avec persuasion mesure une tentative au premier tour du joueur dans chaque rencontre, suivie d’attaques normales si le jet échoue. Une trêve compte comme une réussite. Elle permet de quitter les archives sans le livre. Les autres colonnes ne comptent que les victoires à l’épée. Une capture ou un revers laisse la partie continuer. Le soin d’Ysilde après les loups permet de repartir à pleine santé.

Le reçu est facile à négocier (Éloquence 9), l’infiltration requiert Agilité 12 et l’intimidation de Gaspard chez lui demande Force 15. Une observation précise, une preuve ou une bonne réplique doit aussi pouvoir changer l’issue d’une rencontre. Ne pas répéter le même argument après un échec.

## Simulation de 60 000 duels

Godot 4.7.1, avec le créateur de personnage et le résolveur D20 du projet. Depuis le répertoire contenant project.godot, lancer `godot --headless --path . --script tests/karn_balance.gd`. Les lignes séparées par des points-virgules correspondent au CSV. Les lignes précédées d’un dièse résument les épreuves hors combat.

Chaque spécialisation utilise ses 22 points fixes. Le profil libre, réservé aux parties après une fin complète et volontairement optimisé pour le duel, prend 8 en Force et en Agilité, 2 ailleurs, le nécessaire du Vétéran et Riposte. Tous partent à pleine santé avec 22 points de caractéristiques, avant progression.

Le groupe témoin de trois ennemis partage 30 PV et une seule action. Force 3, arme 3, Agilité 4, armure 1 ou 4, initiative ordinaire, 35 % de frappes puissantes. Ces adversaires servent de référence pour les essais. Aucun ennemi du récit n’a été modifié.

Pour chaque profil et chaque armure, chaque stratégie est rejouée avec les mêmes 1 000 graines initiales. L’attaque normale et la puissante sont répétées seules. Les deux stratégies défensives alternent garde ou esquive avec attaque normale, en commençant par la défense. La dernière stratégie utilise une seule potion dès que 15 PV manquent et attaque normalement autrement. On compte les actions du chasseur, victoires et défaites confondues. Il n’y a ni fuite ni négociation dans cet essai.

### Victoires sur 1 000 contre une armure de 1

| Profil | Normale | Puissante | Garde alternée | Esquive alternée | Normale avec potion |
|---|---:|---:|---:|---:|---:|
| Vétéran | 999 | 996 | 994 | 965 | 1 000 |
| Bretteur | 982 | 974 | 944 | 940 | 996 |
| Traqueur | 749 | 831 | 554 | 302 | 914 |
| Diplomate | 324 | 463 | 164 | 61 | 556 |
| Investigateur | 324 | 463 | 164 | 61 | 556 |
| Libre optimisé | 1 000 | 1 000 | 1 000 | 999 | 1 000 |

**L’adversaire compte autant que le choix du coup.** Face à l’armure 4, le Traqueur passe de 200 victoires en attaque normale à 529 en puissante. Le Bretteur passe de 916 à 972. Le Vétéran conserve un léger avantage en normale dans cet échantillon. Les écarts de quelques victoires restent incertains.

**Garde et esquive.** Contre l’armure 1, le Bretteur gagne presque autant en alternant esquive ou garde, avec 6,85 actions en moyenne contre 9,14. Dans ce test, répéter l’attaque normale lui réussit encore mieux. Alterner systématiquement ne permet pas de juger la valeur d’une esquive au seuil de la mort. Mesurer séparément la réaction des joueurs aux intentions adverses. Une fréquence d’usage ne se déduit pas d’un script qui impose les actions.

**Profil libre.** Son score cumule répartition, arme, armure et talent. Avant de restreindre le choix de talent, comparer des personnages de mêmes caractéristiques, puis vérifier ce que coûte la spécialisation martiale en enquête. Les profils diplomatiques n’utilisent ici aucun de leurs moyens de terminer un affrontement par la parole.

## Les 16 épreuves des détours

Pour chaque profil, le test énumère les 20 faces de chaque jet proposé dans la [répartition des approches](12-Quetes-annexes.md#répartition-des-approches). L’aperçu du reçu est facile au seuil de 9. Les 11 épreuves moyennes ont un seuil de 12. Les trois difficiles concernent la Perception, l’Intelligence et l’Éloquence dans le ravin, au seuil de 15. Après les écuries, examiner l’avis (Perception 18) remplace l’observation des mains. Le tableau compte les deux variantes séparément, sans bonus, preuve, point de destin ni progression.

| Profil | Couples épreuve et face réussis sur 320 |
|---|---:|
| Vétéran et Investigateur | 203 chacun |
| Bretteur | 201 |
| Traqueur | 205 |
| Diplomate | 202 |
| Libre optimisé | 200 |

Ces nombres évaluent la répartition des options. Plusieurs sont exclusives. En partie, observer quelles solutions le joueur repère et choisit. Donner au Traqueur l’occasion d’utiliser Instinct sur les pistes et à l’Investigateur celle d’utiliser Esprit analytique sur les comptes. Une preuve déjà obtenue reste suffisante.

## Budget avant le manoir

Calculs sur les prix de conception, sans remise de talent, butin ou prime annexe. Le solde de 150 couronnes arrive trop tard pour financer ces choix et peut être abandonné en échange du registre. Deux nuits payées à l’auberge représentent ici une hypothèse de budget. Préserver les deux nuits du récit même si le joueur est à sec.

| Exemple de dépenses sur les 50 couronnes | Total | Reste |
|---|---:|---:|
| Deux nuits, deux repas, une potion, péage du couple et reçu | 10 + 6 + 12 + 8 + 6 = 42 | 8 |
| Deux nuits, deux repas, deux potions et le reçu | 10 + 6 + 24 + 6 = 46 | 4 |
| Deux nuits et trois potions | 10 + 36 = 46 | 4 |
| Deux nuits et l’épée au tarif négocié ordinaire | 10 + 45 = 55 | Il manque 5 |
| Deux nuits et l’épée au tarif critique | 10 + 35 = 45 | 5 |

Le marchandage de l’épée à 45 couronnes devient un piège si la seconde nuit payante est obligatoire. Indiquer le coût du lit avant l’achat. Piste à tester si le chasseur est à sec, Berthe lui laisse sa chambre en échange de bois à rentrer. Il se couche trop tard pour récupérer les PV d’une nuit complète. Sa paillasse, son carnet et la scène de l’oubli restent identiques.

Au combat, la potion est consommée dans 942 duels sur 1 000 par le Diplomate contre l’armure 1, contre 207 pour le Vétéran. Le soin gratuit d’Ysilde ne peut pas interrompre un duel. Les simulations montrent donc une utilité tactique. La volonté de payer, le nombre de retours à la cabane et l’intérêt des repas restent à mesurer dans le récit jouable.

## Première séance de jeu à chronométrer

Relever le temps passé au jour 2, le premier combat rencontré et les choix payants refusés faute d’argent. Essayer un parcours direct, un diplomatique et un exploratoire. Pour chaque rencontre, noter les actions, le résultat, les PV avant et après, les potions et les options pacifiques repérées. Viser quatre à sept actions pour un combat ordinaire, puis examiner les valeurs extrêmes par profil. Durées à vérifier en partie complète, de 2 à 3 heures en ligne directe, 3 à 4 heures pour une première partie classique et 4 à 5 heures en exploration approfondie.
