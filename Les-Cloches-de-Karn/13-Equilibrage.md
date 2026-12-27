# Ce que coûte un combat à Brumeval

[Sommaire](README.md) · [Règles](06-Jeu.md) · [Quêtes](12-Quetes-annexes.md) · [Résultats complets](13-Resultats-combats.csv)

## Décisions pour le découpage

1. Proposer l’entraînement de Colin au jour 2, avant la sortie vers le péage. Une démonstration facultative de trois échanges suffit. La refuser ne ferme aucune option.
2. Garder aux quatre combats secondaires une issue pacifique accessible aux personnages peu armés, même après un premier revers. Prévenir avant les affrontements difficiles et indiquer les risques de capture ou de mort.
3. Conserver les valeurs actuelles pour la première version jouable. Tester en priorité les profils qui arrivent au Sonneur sans la fiole et les enchaînements de combats sans repos.
4. Conserver le prix des potions et le soin quotidien d’Ysilde. Faire apparaître les occasions d’achat avant le départ vers Karn, où elle ne pourra plus soigner le chasseur.

## Jour 4 · Du manoir à la porte sud

La difficulté dépend de la situation et des ressources que le joueur a gardées. Le garde des Veyr a 15 PV et 3 en Agilité. À égalité, le chasseur agit en premier. Les deux hommes du doyen partagent 20 PV, ont 4 en Agilité et jouent une seule fois par tour. Le chasseur conserve ses blessures entre les deux rencontres. Il peut boire une potion depuis sa fiche. Même après un mensonge raté, il peut laisser passer les hommes ou les payer s’il lui reste huit couronnes.

Le marchand demande six couronnes pour l’original, mais montrer seulement une partie du reçu lui coûte peu (Éloquence 9). Dégager le registre à temps reste une épreuve moyenne (Agilité 12). Gaspard hésite à confier un livre qui peut ruiner les siens. Le convaincre en évoquant l’accès du clerc demande 12 en Éloquence au total. L’intimider chez lui demande 15 en Force au total. Les voies par la preuve, la confiance et le contrat restent ouvertes selon le parcours.

Depuis le dossier du projet, lancer `godot --headless --path . --script res://tests/day_four_balance.gd`. Les valeurs viennent des scènes jouables. Chaque colonne mesure les victoires sur 3 000 essais à pleine santé au départ, en attaque normale, équipement initial. Un point par caractéristique à la création puis deux en Perception à la fin du chapitre I. Le script teste aussi une répartition sans renfort physique.

| Profil | Garde seul | Patrouille seule | Les deux sans soin | Les deux avec une potion entre eux | Loups puis les deux sans soin |
|---|---:|---:|---:|---:|---:|
| Vétéran | 100 % | 100 % | 99,8 % | 100 % | 98,9 % |
| Bretteur | 100 % | 99,8 % | 99,1 % | 99,8 % | 92,4 % |
| Traqueur | 97,4 % | 88,4 % | 63,6 % | 83,9 % | 32,8 % |
| Diplomate et Investigateur | 89,6 % | 57,2 % | 23,5 % | 45,9 % | 3,0 % |

Les taux sont arrondis. Le soin complet d’Ysilde après les loups permet de repartir à pleine santé. Une défaite contre le garde mène à Gaspard et une défaite contre la patrouille laisse de l’avance au doyen. Le récit continue dans les deux cas.

## Simulation de 60 000 duels

Godot 4.7.1, avec le créateur de personnage et le résolveur D20 du projet. Depuis le répertoire contenant project.godot, lancer `godot --headless --path . --script tests/karn_balance.gd`. Les lignes séparées par des points-virgules correspondent au CSV. Les lignes précédées d’un dièse résument les épreuves hors combat.

Chaque spécialisation investit un point libre dans chacune des cinq caractéristiques. Le profil libre, volontairement optimisé pour le duel, prend 8 en Force et en Agilité, 2 ailleurs, le nécessaire du Vétéran et Riposte. Tous partent à pleine santé avec 22 points de caractéristiques, avant progression.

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

## Les 14 épreuves des détours

Pour chaque profil, le test énumère les 20 faces de chaque jet proposé dans la [répartition des approches](12-Quetes-annexes.md#répartition-des-approches). L’aperçu du reçu est facile au seuil de 9. Les 11 épreuves moyennes ont un seuil de 12. Les deux difficiles concernent la Perception et l’Éloquence dans le ravin, au seuil de 15. Aucun bonus circonstanciel, preuve, point de destin ou progression.

| Profil | Couples épreuve et face réussis sur 280 |
|---|---:|
| Vétéran, Bretteur, Traqueur | 186 chacun |
| Diplomate | 184 |
| Investigateur | 182 |
| Libre optimisé | 187 |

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

Relever le temps passé au jour 2, le premier combat rencontré et les choix payants refusés faute d’argent. Essayer un parcours direct, un diplomatique et un exploratoire. Pour chaque rencontre, noter les actions, le résultat, les PV avant et après, les potions et les options pacifiques repérées. Viser quatre à sept actions pour un combat ordinaire, puis examiner les valeurs extrêmes par profil. La durée de 3 à 5 heures reste une hypothèse.
