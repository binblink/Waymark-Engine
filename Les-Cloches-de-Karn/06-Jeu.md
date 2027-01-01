# Fiche de jeu

[Sommaire](README.md) · [Dialogue témoin](01-Direction.md)

## Démo du premier chapitre

Le premier assaut du sanglier annonce les dégâts de la charge, puis explique la garde et l’esquive. Les deux boutons pulsent uniquement à ce premier choix. Au deuxième, l’indice distingue la Puissante ordinaire de celle qui profite d’une ouverture. Les autres adversaires annoncent la menace sans suggérer de réponse. À la moitié de leurs PV ou en dessous, un geste propre à l’adversaire remplace le premier dans l’alerte et pendant le choix. Le Sonneur conserve ses propres signes. Aucun changement de probabilité ni de dégâts.

Le dé ivoire et le dé adverse partagent les mêmes échantillons de [Casino Audio](https://kenney.nl/assets/casino-audio) sous licence CC0. Les impacts suivent la vitesse de contact et les derniers bruits suivent la rotation au sol. Le réglage des bruitages s’applique aux jets du récit et aux duels.

Le mot de la fille de Gaspard et le signet sont manuscrits. À l’église, le double t de « mettant » et le t d’« écouter » apparaissent côte à côte, y compris sans examen préalable chez Gaspard.

Après « Merde. », la flèche déclenche le fondu du livre. En démo, le carnet clôt l’extrait avant le palier, sans déverrouiller de profil ni compter une fin. La sauvegarde automatique reste sur le réveil. Dans le jeu complet, le même fondu mène à la progression du chapitre I.

## Intentions retenues

L’aventure propose une difficulté unique, normale, sans sélecteur au lancement. Les seuils des épreuves varient selon l’action tentée. Le joueur dispose de trois points de destin et peut transporter trois potions de soin.

Un chasseur de primes au nom personnalisable. Des combats, du marchandage avec jets de dés et des confrontations que l’on peut résoudre grâce à ses caractéristiques, au dialogue et à la répartie.

## Lecture et reprises

La numérotation commence à 1 et 2 au nouveau contrat et continue après chaque duel et palier. Chaque sauvegarde mémorise le numéro de la première double page du passage, y compris si le joueur sauvegarde sur une suite. Une ancienne partie sans numéro reprend à 1 et 2. Boire une potion actualise la page en place. Le livre privilégie les fins de paragraphe, puis les fins de phrase hors dialogue. Il évite de séparer une réplique de son incise lorsque les deux colonnes le permettent. Pour une très courte scène à choix, le récit tient à gauche et les options lui font face. Dès le prologue, une flèche remplace les transitions sans alternative. Un geste engageant, comme tenir la promesse faite à Anselme, copier le signet ou consommer une potion, garde son bouton. Elle conserve les conditions et les conséquences de la transition. « Réduire les effets » remplace la page tournée par un fondu court.

Le menu Charger propose les chapitres terminés. Les entrées sont le titre à Brumeval, le réveil du jour 3, l’aube du jour 5 et le matin à Karn. La partie enregistre l’état à l’entrée du chapitre. Le palier validé ou la fin du chapitre IV rend cet état disponible. Une nouvelle partie conserve chaque reprise jusqu’à ce que ce chapitre soit de nouveau achevé. Les anciennes sauvegardes ne permettent pas de reconstituer les débuts de chapitre antérieurs.

Le menu identifie déjà le chapitre I à la porte de Brumeval et le IV au réveil à Karn. La fiche rappelle le Destin. Chaque palier décrit l’usage des cinq caractéristiques. L’Agilité améliore la précision du chasseur et réduit les chances de toucher de ses adversaires. Elle sert aussi à esquiver, à fuir et à se déplacer discrètement. La bourse accorde « 1 couronne ». La négociation à la forge exige au minimum le prix d’une réussite critique, 35 couronnes ou 27 après remise.

La première note signale la plume dans la fiche. À la première ouverture du plan, le joueur apprend à choisir le losange puis à confirmer le trajet. Avant le souper, rappeler les détours encore disponibles ce soir. Au deuxième passage devant le Sanglier, les muletiers ont fini de rentrer les bêtes. Après le gué, les flèches conduisent à la lisière puis chez Ysilde. Le joueur peut raconter un souvenir d’Aubin ou laisser Colin répondre. Le rapport, la seizième fiche et le passage au jour 4 restent acquis dans les deux cas. Après avoir parlé des lanternes, le chasseur peut laisser Mortemer partir sans évoquer Constance ni réclamer un écrit.

Au clocher, la question sur les risques se lit à la fin du frottis. Si le chasseur a le registre et la fiole, il demande si le plan peut marcher, puis interroge Éléonore sur la relève à la fin du pari. Sinon, il passe directement à la question sur la relève. La question facultative à Constance et la réponse au garçon restent jouables. Le joueur découvre le prix de la relève avant de rouvrir le carnet.

Le [treuil](../Apercus/Grimoire/treuil.png) occupe la page gauche. Trois tractions vers le bas ou trois pressions sur Entrée font monter la barre. Chaque cran est enregistré sur la même double page. Les losanges se remplissent au fil des tractions. Le récit à droite conserve le souvenir du cordon, le maillon qui échappe au chasseur, puis le cliquet. Aucun jet ni risque d’échec. La vue du parvis n’apparaît qu’après la poussée. La [dernière page du carnet](../Apercus/Grimoire/lecture_verite_carnet.png) rappelle les retours, trois choix et les seules fins découvertes sur six. « Cinquante couronnes » compte parmi ces fins sans débloquer le profil libre. Les deux départs du mercenaire comptent pour une seule fin.

## Création du personnage

Pour la première partie, une double page sans flèches présente **Le Chasseur**. Le joueur le nomme et signe le contrat. Il commence avec 35 PV, 50 couronnes, 3 points de destin, une épée de valeur 4 et une armure légère de valeur 1. Il n’a ni potion ni accessoire. Son talent Instinct ajoute 2 aux jets de discrétion et de détection prévus dans les scènes, sans bonus de combat.

Après une fin complète de l’aventure, y compris « Le mercenaire », le profil libre devient disponible pour les parties suivantes. Le déblocage est enregistré localement, séparément des sauvegardes. « Cinquante couronnes », les morts au combat et les aperçus ne le débloquent jamais. Les fins complètes portent `complete_adventure: true` dans leur objet `end`, avec un type distinct de `death` et de `chapter`. « Le mercenaire » ramène à sa propre confirmation. Les [quatre fins du clocher](../Waymark-Engine-main/story/scenes/fins.json) ramènent au dernier passage par `i4_choix`. La reprise restaure le contrat avant paiement, les objets et les décisions déjà prises à ce moment, y compris un refus du garçon. Le profil libre reste acquis.

Après déblocage, les flèches alternent entre le Chasseur et le profil libre. Les anciennes sauvegardes conservent leurs scores, leur portrait, leur talent et leur équipement.

### Spécialisations et talents passifs

La première ligne décrit le profil actuel. Les cinq spécialisations suivantes restent documentées pour les anciennes parties.

| Profil | Points forts | Équipement initial | Talent passif | Effet |
|---|---|---|---|---|
| Le Chasseur | Force, agilité, perception | Épée, armure légère | Instinct | Discrétion et détection +2 sur les jets concernés. |
| Le Vétéran | Force, perception | Épée longue, cotte de mailles | Endurci | Réduit les dégâts reçus. |
| Le Bretteur | Agilité, force | Rapière, armure légère | Riposte | Accorde une contre-attaque gratuite après chaque esquive réussie. |
| Le Traqueur | Perception, agilité | Épée courte, nécessaire de crochetage | Instinct | Améliore les jets de discrétion et de détection. |
| Le Diplomate | Éloquence, intelligence | Épée, vêtements élégants | Marchandage | Réduit le prix des marchandises. |
| L’Investigateur | Intelligence, perception | Épée, nécessaire d’investigation | Esprit analytique | Améliore les jets de déduction et de connaissance. |

Avec le profil personnalisé, le joueur choisit librement **un seul talent parmi les cinq**, indépendamment de ses caractéristiques et de son équipement.

### Caractéristiques de départ

| Profil | Force | Agilité | Intelligence | Éloquence | Perception |
|---|---:|---:|---:|---:|---:|
| Chasseur | 5 | 5 | 3 | 4 | 5 |
| Vétéran | 7 | 4 | 3 | 3 | 5 |
| Bretteur | 5 | 7 | 3 | 4 | 3 |
| Traqueur | 4 | 5 | 3 | 3 | 7 |
| Diplomate | 3 | 3 | 5 | 7 | 4 |
| Investigateur | 3 | 3 | 7 | 4 | 5 |

Tous les profils commencent avec **22 points au total**. Le profil personnalisé peut partir de 1 partout, ce qui laisse 17 points à répartir librement.

Chaque caractéristique doit rester entre 1 et 8 à la création. En cours de partie, le plafond passe à 10.

### Progression par chapitre

À la fin de chacun des trois premiers chapitres, le joueur ajoute **un point au corps** (Force ou Agilité) et **un point à l’esprit** (Intelligence, Éloquence ou Perception), sans dépasser 10. Les anciens personnages conservent leurs scores. Si les deux caractéristiques physiques sont déjà à 10, choisir deux caractéristiques mentales différentes. Chaque palier est accordé une seule fois, quel que soit le chemin emprunté. Il ne dépend ni des combats remportés ni des jets réussis.

| Étape | Total après répartition |
|---|---:|
| Création | 22 |
| Fin du chapitre I | 24 |
| Fin du chapitre II | 26 |
| Fin du chapitre III | 28 |

Les 6 points supplémentaires sont disponibles dès le début du chapitre IV. Aucun décompte d’expérience n’est nécessaire.

## Base à tester

| Caractéristique | Usages |
|---|---|
| Force | Combat, intimidation, obstacles |
| Agilité | Esquive, discrétion, vol, crochetage |
| Intelligence | Déduction, connaissances, compréhension |
| Éloquence | Négociation, persuasion, mensonge, répartie |
| Perception | Pièges, secrets, détection des mensonges, repérage des embuscades |

Suivre aussi les points de vie, les couronnes, l’équipement, les relations et les informations acquises.

### Points de vie et états de santé

**PV maximum = 20 + (Force × 3)**. À la création, le chasseur dispose de 23 à 44 PV maximum. Avec 10 en Force, il atteint 50 PV maximum.

| Part des PV restants | État |
|---|---|
| Plus de 75 % | En bonne santé |
| Plus de 50 % et jusqu’à 75 % inclus | Légèrement blessé |
| Plus de 25 % et jusqu’à 50 % inclus | Blessé |
| Plus de 0 % et jusqu’à 25 % inclus | Gravement blessé |
| 0 PV | Hors de combat |

Comparer les PV restants aux seuils avant tout arrondi d’affichage. Avec 38 PV maximum, le chasseur est gravement blessé de 1 à 9 PV, blessé de 10 à 19, légèrement blessé de 20 à 28 et en bonne santé de 29 à 38.

Ces états dépendent uniquement des PV restants. Ils peuvent modifier les passages du récit, les illustrations et les réactions des personnages. Ils n’appliquent aucun malus aux caractéristiques. La version actuelle ne suit aucune blessure persistante.

### Récupération des points de vie

| Méthode | PV récupérés | Coût |
|---|---:|---:|
| Repas à l’auberge | 5 PV | 3 couronnes |
| Nuit complète à l’auberge | 50 % des PV maximum | 5 couronnes |
| Nuit dans les ruines de Karn | 50 % des PV maximum | Gratuit, une seule fois au réveil du jour 6 |
| Potion de soin | 15 PV | 12 couronnes |
| Soins chez Ysilde | Retour au maximum | Gratuit, une fois par jour du récit |

Au matin du jour 4, Ysilde propose sa dernière potion de soin pour 12 couronnes. Elle reste disponible au retour du sentier des bergers, même sans combat. Le stock `potion_ysilde_j4` passe à 1 dès l’achat. Il faut une place libre et douze couronnes. Acheter et recevoir les soins gratuits sont indépendants, dans les deux ordres.

Au jour 4, la visite de retour après le combat des loups propose le soin d’Ysilde, même en cas de fuite ou de défaite. Une acceptation fixe `soins_ysilde_j4` à 1. Le retour après la patrouille respecte cet état. Les grilles affichent les PV, les potions et le risque de combats successifs. La défaite contre le garde ramène chez Gaspard. Face aux deux hommes de Mortemer, on peut mentir (Éloquence 12), payer huit couronnes, combattre ou les laisser passer. Une fuite ou une défaite leur donne aussi de l’avance.

Les soins ne dépassent jamais les PV maximum. Le repos suit le calendrier du récit. Le joueur ne peut pas ajouter de nuit pour récupérer davantage de PV.

À Karn, annoncer le soin sur l’écran du troisième palier, sous les PV maximum. Une fois les deux points validés, ajouter la moitié du nouveau maximum, arrondie comme à l’auberge. Avec 5 PV sur 35, le chasseur se réveille à 23 PV. La reprise au matin ou au seuil du Sonneur ne rejoue pas le repos. Le retour depuis les catacombes passe par le ravin et ne donne aucun soin.

Le chasseur transporte au maximum trois potions de soin. En combat, boire une potion consomme un tour d’action. La fiole destinée aux malades de Karn reste un objet de quête distinct, hors de cette limite.

### Épreuves hors combat au D20

Si le joueur possède une preuve ou un objet qui suffit à résoudre la situation, il réussit automatiquement, sans lancer de dé.

Pour les autres épreuves, calculer **1d20 + caractéristique + bonus d’équipement + bonus de talent applicable**. Un résultat naturel désigne la face du dé avant tout bonus.

| Jet | Issue |
|---|---|
| 20 naturel | Réussite critique, même si le total reste sous le seuil. |
| 2 à 19, total supérieur ou égal au seuil | Réussite. |
| 2 à 19, total inférieur au seuil | Échec, avec une conséquence narrative éventuelle. |
| 1 naturel | Échec critique, même si le total atteint le seuil. |

Une scène peut prévoir un avantage supplémentaire sur un 20 naturel ou une conséquence défavorable supplémentaire sur un 1 naturel. Si elle ne prévoit aucune conséquence spécifique, le critique suit la branche ordinaire correspondante. Deux branches suffisent donc pour écrire une épreuve.

| Très facile | Facile | Moyen | Difficile | Très difficile | Exceptionnel |
|---:|---:|---:|---:|---:|---:|
| 6 | 9 | 12 | 15 | 18 | 22 |

#### Affichage du jet

Avant le choix, afficher la caractéristique et le niveau de difficulté en toutes lettres. Dès l’ouverture du lancer, montrer le seuil, la caractéristique et chaque bonus ou malus. Donner ensuite la valeur minimale à obtenir sur le dé, en intégrant les bonus et les critiques. Un 1 échoue toujours et un 20 réussit toujours. Rappeler qu’on peut cliquer ou faire glisser le dé. Ne pas afficher de pourcentage de réussite.

> **[Éloquence — Difficile]** Convaincre le garde de vous laisser passer.

Une fois l’action choisie, le dé attend le [lancer du joueur](#lancer-du-d20). L’animation révèle le seuil, la face du D20, la caractéristique et chaque bonus applicable. Afficher ensuite le total et l’issue du jet. Sur un 1 ou un 20 naturel, mettre en évidence la face qui décide du résultat.

> Seuil 15 · Dé 9 + Éloquence 4 + Équipement 2 = **15 · Réussite**

#### Points de destin

Le joueur commence chaque aventure avec **3 points de destin** pour ses épreuves hors combat. Uniquement après un premier échec, il peut le conserver ou dépenser 1 point pour relancer. Le bouton indique le coût. Juste en dessous, afficher le solde et préciser que le second résultat est définitif.

Une animation distincte accompagne la relance du D20. Le seuil et les bonus restent identiques. Le second résultat remplace le premier, même s’il est moins favorable. Il est définitif, y compris sur un résultat critique.

Appliquer les conséquences une seule fois, après acceptation du premier résultat ou dès la fin de la relance. À zéro point, le premier résultat est définitif.

#### Repères d’équilibrage

Pour un seuil de 15, sans bonus ni malus, chaque point de caractéristique ajoute 5 points de pourcentage de réussite.

| Caractéristique | 1 | 3 | 5 | 8 | 10 |
|---|---:|---:|---:|---:|---:|
| Réussite | 35 % | 45 % | 55 % | 70 % | 80 % |

### Achat d’une épée à la forge

Les deux nuits sont déjà réglées. L’apprentie obtient huit couronnes de réduction si les deux commandes sont sauvées (`fer = deux`). Le Chasseur gagne 1 dégât en achetant l’épée longue. Pour les autres, comparer les dégâts de base avant armure, Force comprise, avec les deux armes.

| Jet d’Éloquence 12 | Prix ordinaire | Avec remise |
|---|---:|---:|
| Réussite critique | 35 | 27 |
| Réussite | 45 | 37 |
| Échec | 60 | 52 |
| Échec critique | 70 | 62 |

Avant tout jet, le joueur peut payer directement 60 couronnes ou 52 avec la remise. Après négociation, seule la nouvelle offre reste accessible. Une relance de destin fait partie de l’unique tentative. Seul le résultat définitif détermine `tarif`. On peut reposer l’épée puis revenir au comptoir jusqu’au souper. La carte conserve le même trajet et la quête des deux commandes ne se rejoue pas. Une offre déjà fixée dans une ancienne sauvegarde conserve son prix.

### Rencontre témoin · Trois bandits

> — La route est dangereuse, voyageur. Heureusement pour vous, nous assurons votre protection. Vingt pièces devraient suffire.

Rendre possibles le combat, le paiement, la fuite, l’intimidation, la présentation d’un sceau ou une réplique. « Vingt pièces ? Pour cette somme, j’espère que le repas est compris. »

Avec assez de perception, le chasseur remarque une blessure chez le chef. S’il dispose de soins, il peut les proposer. Avec dix couronnes ou plus, employer « Votre blessure a mauvaise mine. Je peux la soigner. » En dessous de dix couronnes, proposer la réplique suivante.

> — Ma bourse contient moins de dix pièces. Mais je possède de quoi soigner cette vilaine blessure.

## Lancer du D20

Le joueur déclenche chacun de ses jets. Les relances de destin sont réservées aux épreuves hors combat. Le dé apparaît quand l’action choisie nécessite un jet. Deux gestes sont disponibles à chaque lancer.

- **Clic** — Cliquer sur le dé pour le lancer.
- **Lancer gestuel** — Saisir le dé, déplacer la souris puis relâcher. La direction et la vitesse du geste influencent la trajectoire et les rebonds. Le résultat reste aléatoire, indépendant du geste.

Le D20 du joueur est en ivoire ancien à gravures dorées. L’adversaire lance automatiquement un D20 en obsidienne noire à gravures rougeoyantes.

En combat, le dé apparaît au centre de l’arène. À l’arrêt du dé, les bonus s’affichent progressivement autour du résultat, puis l’action se résout à l’écran. Les réussites et échecs critiques ont chacun leurs propres effets visuels et sonores.

## Actions de combat

| Action | Effet |
|---|---|
| Attaque normale | Inflige les dégâts standards avec une bonne précision. |
| Attaque puissante du chasseur | Précision −4, dégâts × 1,5. |
| Défense | Réduit de 70 % les dégâts de la prochaine attaque adverse, sans jet de défense. |
| Esquive | Tente d’éviter entièrement une attaque. |
| Objet | Utilise une potion ou un autre consommable. Boire une potion prend un tour. |
| Fuite | Tente de quitter le combat si la rencontre le permet. |

### Résolution des attaques

La **défense passive** vaut **8 + Agilité de la cible**. Une attaque touche si sa précision atteint ou dépasse cette défense, sauf résultat critique.

| Action | Précision | Dégâts avant armure |
|---|---|---|
| Attaque normale | 1d20 + Agilité | Dégâts de l’arme + Force |
| Attaque puissante du chasseur | 1d20 + Agilité − 4 | (Dégâts de l’arme + Force) × 1,5 |
| Attaque puissante adverse | 1d20 + Agilité | (Dégâts de l’arme + Force) × 2 |

- **20 naturel** — L’attaque touche automatiquement et ses dégâts sont doublés avant déduction de l’armure.
- **1 naturel** — L’attaque échoue et la cible contre-attaque.
- **De 2 à 19** — Comparer la précision à la défense passive. Une attaque manquée n’inflige aucun dégât.

Sur une touche, soustraire l’armure de la cible après les multiplicateurs. Une attaque réussie inflige au minimum 1 dégât.

À Agilité égale, sans autre modificateur, une attaque normale ou puissante adverse touche sur 8 ou plus (65 %) et une attaque puissante du chasseur sur 12 ou plus (45 %). Ces probabilités incluent le 20 naturel.

### Défense et esquive

**Défense.** Le personnage réduit de 70 % les dégâts qu’il reçoit lors de la prochaine attaque adverse. Cette réduction est garantie, sans jet de défense. L’armure reste applicable. Face à une attaque puissante, si le chasseur est encore debout, il riposte à demi-dégâts, même si l’ennemi manque son coup. Sur un 1 naturel, une seule riposte.

**Esquive.** Le joueur lance son D20. Le seuil est atteint si **1d20 + Agilité du joueur ≥ 10 + Agilité adverse**. Contre un coup puissant, ajouter 4 au jet. Toute réussite déclenche alors une seule riposte à dégâts normaux, même sans talent.

| Résultat du jet d’esquive contre un coup normal | Conséquence |
|---|---|
| 20 naturel | Aucun dégât et une contre-attaque gratuite. |
| Réussite ordinaire | Aucun dégât. |
| Échec ordinaire | Dégâts normaux. |
| 1 naturel | Dégâts reçus augmentés de 50 %. |

À Agilité égale, le joueur réussit sur 10 à 20, soit 55 % des jets, dont 5 % de réussites critiques. Contre une attaque puissante, il réussit dès 6, soit 75 %.

**Riposte.** Le porteur de ce talent contre-attaque gratuitement après chaque esquive réussie. Sur un 20 naturel, le talent et le critique donnent ensemble une seule contre-attaque. Une contre-attaque ne peut jamais en déclencher une autre.

### Contre-attaques

Dans les deux camps, une contre-attaque se déclenche immédiatement après un 1 naturel de l’attaquant, un 20 naturel en esquive ou une esquive réussie avec Riposte ou face à une attaque puissante. La garde contre une attaque puissante permet aussi de riposter si le chasseur survit. La riposte ne coûte aucune action et touche sans jet de précision. Elle ne peut ni produire de coup critique ni déclencher une autre contre-attaque.

Sauf contre un coup puissant esquivé, elle inflige 50 % des dégâts d’une attaque normale du personnage qui riposte, arrondis à l’entier supérieur. Pour une attaque normale à 9 dégâts, la contre-attaque en inflige 5.

Enchaîner le mouvement de riposte avec l’esquive ou l’attaque manquée, sans interrompre l’animation pour afficher un dé.

**Réglages provisoires de la démo D20** — L’épée longue vaut 5 dégâts, la rapière et l’épée 4, l’épée courte 3. La cotte de mailles absorbe 2 dégâts, l’armure légère 1 et Endurci 1 de plus. On applique les multiplicateurs offensifs, puis l’armure et enfin la garde. Arrondir les dégâts à l’entier supérieur, avec un minimum de 1. Pour la riposte, arrondir la demi-attaque avant armure.

L’esquive remplace le jet de l’attaque annoncée. Un 1 en fuite donne une attaque supplémentaire avant le prochain choix. Le seuil du dialogue baisse de 2 sous 30 % des PV. Dans la démo, une fuite critique rapporte une potion dans la limite de trois. Ces valeurs et récompenses sont à tester avant validation pour le récit.

### Combats de groupe

Plusieurs ennemis apparaissent dans l’arène. Le chasseur cible le groupe entier, qui partage une réserve de PV, annonce une seule intention et effectue une seule action par tour. À mesure que les PV diminuent, les ennemis tombent à l’écran.

| PV restants du groupe de trois bandits | Bandits encore debout |
|---|---:|
| Plus des deux tiers | 3 |
| Plus du tiers et jusqu’aux deux tiers inclus | 2 |
| Plus de 0 et jusqu’au tiers inclus | 1 |
| 0 PV | 0 · Groupe vaincu |

Comparer les fractions avant tout arrondi d’affichage. Le dernier bandit peut proposer sa reddition si la scène le prévoit. La règle du dialogue reste distincte. Pour un groupe de 30 PV, le dernier bandit reste seul dès 10 PV. À 9 PV, le groupe est encore à 30 %. Il devient plus facile à convaincre à partir de 8 PV.

### Initiative contextuelle

Au début du combat, la situation narrative détermine qui agit en premier. Aucun jet d’initiative supplémentaire.

| Situation | Premier à agir |
|---|---|
| Le chasseur surprend son adversaire | Le chasseur |
| Le chasseur détecte une embuscade grâce à sa Perception | Le chasseur |
| Le chasseur tombe dans une embuscade sans la détecter | L’adversaire |
| Rencontre ordinaire | Le combattant le plus agile. En cas d’égalité, le chasseur commence. |

Si l’adversaire commence, résoudre son action d’ouverture avant de proposer un choix au joueur. Les indices présentés au premier choix du joueur concernent alors la prochaine action adverse.

### Intentions adverses

Hors du cycle du Sonneur et de la première charge du sanglier, une attaque préparée a 35 % de chances d’être puissante après un coup normal. Après un coup puissant, le suivant est toujours normal. La charge du sanglier garde ses boutons à la même hauteur après le premier assaut. Le risque du duel contre le Sonneur est marqué par un crâne dessiné. Si l’adversaire ouvre le combat, le premier coup est normal. Le coup supplémentaire après un 1 en fuite est également normal. Le jeu annonce la nature du coup quelle que soit la Perception. Si l’adversaire prend l’initiative, il frappe avant le premier choix. Au marché, Colin annonce son coup et montre comment le bloquer ou l’esquiver.

**Les gardes de Marrek.** Sur la route et dans la forêt, Marrek observe sans frapper. Après deux Attaques, Puissantes ou Esquives identiques de suite, il crie « Il recommence ! ». Le bouton annonce −4 pour chaque répétition supplémentaire. Une Puissante répétée subit donc −8 au total. Changer d’action coupe la série, même avec une potion, une défense ou une tentative de dialogue. Ouvrir puis refermer le menu du dialogue ne consomme aucun tour. Les coups des gardes ne coupent pas la série. La chasseuse ne bénéficie jamais de cette règle.

**Le Sonneur.** Aux assauts 2, 5, 8 et suivants, une cloche sonne et la quatrième main se lève. Une Puissante réussie fait retomber la main, empêche le Sonneur de frapper à cet assaut et transforme le coup de l’assaut suivant en attaque normale. Sans interruption, les assauts 3, 6, 9 et suivants sont puissants et annoncés. Le cycle reste calé sur les multiples de trois. Le +2 à la première esquive reste indépendant du rythme. Une pause conserve le tour et les effets en cours. Un nouvel essai réinitialise le combat.

**Ouverture.** Dans tous les duels, une esquive réussie contre un coup puissant ou une défense dont le chasseur sort vivant donne une ouverture, même si le coup gardé manque sa cible. Une riposte automatique ne la consomme pas. Au prochain choix seulement, la Puissante conserve sa précision normale. Toute action choisie dépense l’ouverture, même un échec. La garde et l’esquive peuvent aussitôt en créer une nouvelle. Le malus de Marrek reste indépendant. Aucun bouton ne passe en doré pendant une ouverture, une alerte ou le signal de la quatrième main. Seul le sanglier fait pulser Défense et Esquive pour guider le premier duel.

**Revanche.** Face au Sonneur uniquement, le premier clic sur « Recommencer le combat » donne +1 aux jets d’Attaque, de Puissante et d’Esquive. Les essais suivants conservent ce +1 sans cumul. Le rappel apparaît au premier assaut de chaque revanche pour laisser ensuite le résultat du dernier coup visible. Ce bonus se cumule avec l’observation des bras et l’esquive face à une puissante. Il survit à la pause et aux revanches successives du même duel. Il ne fait partie ni du personnage ni des sauvegardes. Recharger la scène relance le combat sans bonus.

**Portrait.** En dessous du tiers des PV maximum, le Chasseur apparaît blessé. À partir du tiers, il reprend son apparence habituelle. Cet effet visuel est indépendant du seuil de défaite mortelle.

### Lecture du duel et carnet de chasse

Les entrées ordinaires durent 3,5 secondes. Pour le Sonneur (`d20.strike = "bell"`), quatre coups de cloche révèlent un poing, deux mains, le voile et la silhouette entière. Les flammes découvrent le duel. Au dernier écho, le nom du chasseur s’efface lettre par lettre puis revient. Cette entrée dure environ 12 secondes. Le volume du jeu règle les cloches. Un clic ou Entrée passe la présentation et coupe le son. Quitter le combat coupe aussi l’écho. **Réduire les effets** supprime toutes les entrées.

Les gestes annoncés viennent du champ `d20.gesture` de chaque rencontre. Le premier avertissement dure 1,5 seconde et les suivants 0,9 seconde. Un clic passe le bandeau. « Attention ! » et le geste restent visibles pendant le choix. L’ouverture adverse ne déclenche pas d’alerte.

La lame dorée accompagne le coup du chasseur. Les adversaires armés frappent de la droite, avec une lame froide. Le sanglier charge au ras du sol, les loups laissent trois griffures et le Sonneur produit une onde. La garde dure jusqu’au résultat du jet adverse. Les PV du chasseur diminuent au contact avant que la riposte éventuelle touche l’adversaire. Une esquive réussie laisse une traînée, sans modifier le jet ni son résultat.

La victoire et la défaite conduisent au [carnet de chasse](Bible-Visuelle/Registre.md#carnet-de-chasse). La séquence dure 6,2 secondes, ou 8 secondes en cas de mort. Un clic ou Entrée montre la page immédiatement. L’issue du combat est déjà calculée. Une fuite ou un accord donne directement le même dessin au crayon. L’option persistante **Réduire les effets** conserve l’avertissement et la garde, supprime les secousses, le négatif et les mouvements de caméra et remplace la fin par un fondu.

### La charge du sanglier

Le pré et les traces rejoignent `p_sanglier`. Passer au galop demande un jet d’Agilité à 13. Un échec ou le choix de dégainer mène au duel. Le joueur a l’initiative et voit la première charge puissante annoncée avec une aide sur la garde et l’esquive. Les tours suivants suivent la règle habituelle. Ni fuite ni dialogue. La défaite laisse 12 PV et ne tue jamais. Seuls les blessés après le duel entendent l’offre de soins d’Anselme en l’aidant ou en le raccompagnant. La réplique à Berthe dépend du combat, quelle qu’en soit l’issue.

### Défaite à zéro PV

Après le prologue, le danger se fixe à l’entrée du combat. Si les PV de départ multipliés par quatre ne dépassent pas les PV maximum (8 PV sur 35, mais pas 9), le choix indique « Gravement blessé · défaite mortelle ». Une potion pendant le duel ne change pas cette règle. Au-dessus du seuil, la défaite habituelle s’applique même si le chasseur passe sous le quart de ses PV pendant le combat. Le Sonneur reste mortel dans tous les cas. Voir les [textes de mort](../Ecriture-Karn/Defaites-mortelles.md).

| Issue | Conséquence |
|---|---|
| Défaite non mortelle | Le chasseur se réveille avec quelques PV. Selon la rencontre, il peut avoir perdu de l’or ou de l’équipement. |
| Capture | Une séquence narrative permet au chasseur de tenter de s’échapper ou de négocier sa libération. |
| Défaite mortelle | Un texte de fin propre à la rencontre raconte la mort du chasseur. |

Après une mort, les mêmes commandes que pour le Sonneur permettent de reprendre le duel dans son état initial, de reprendre avant le combat si la sauvegarde automatique existe, de charger la sauvegarde manuelle disponible ou de recommencer l’aventure.

### Fuite en combat

Chaque rencontre qui autorise la fuite prévoit une destination narrative en cas de réussite. La fuite est impossible si le chasseur est enfermé, si l’issue est physiquement bloquée ou si le duel contre le Sonneur est engagé. Le retour à Brumeval avec Éléonore reste possible avant le duel et après une victoire.

Le joueur lance son D20. La fuite réussit si **1d20 + Agilité du chasseur ≥ 10 + Agilité adverse**. Les résultats naturels de 1 et de 20 priment sur le total.

| Résultat | Conséquence |
|---|---|
| 20 naturel | Le chasseur rejoint la destination prévue et bénéficie d’une occasion favorable liée à la scène. |
| Réussite ordinaire | Le chasseur quitte le combat et rejoint la destination prévue. |
| Échec ordinaire | Le chasseur perd son tour et reste en combat. |
| 1 naturel | Le chasseur reste en combat et l’adversaire bénéficie d’une attaque gratuite. |

### Talents hors combat

Le bonus de talent vaut +2 sur les épreuves prévues. Instinct aide à observer le fossé, à suivre Aldren, à repérer la descente des loups, à retirer le registre discrètement et à observer les quatre bras du Sonneur. Marchandage sert à la forge et devant le marchand d’huile. Esprit analytique aide à découper le fer, à retracer les versements au moulin et à exploiter la contradiction de l’ordre de détention. Les deux approches de la piste des loups donnent le même bonus. Le nécessaire d’investigation et les vêtements conservent leurs effets propres.

#### Ce que les jets permettent de découvrir

Le [tableau des jets](../Apercus/Audit-jets/Jets-de-Karn.html) détaille les seuils, les issues, les autres choix et les informations que l’on peut retrouver ailleurs. Les deux lignes du moulin correspondent au même choix selon que le chasseur a déjà vu les initiales ou non.

Chez Aldren, examiner les autres emprunts (Intelligence 12) révèle un souvenir de lecture en famille. Les deux livres restent accessibles aux mêmes conditions. À la forge, le muletier et l’apprentie réagissent chacun à une solution différente. Au moulin, la réussite révèle l’anniversaire de Margot après la signature d’Hugues. Aucun prix ni indice indispensable ne dépend de ces ajouts.

Derrière le pilier, le joueur peut écouter sans lancer le dé ou faire une seule tentative. Un échec laisse toutes les issues ouvertes. Le retour au seuil ne permet pas de relancer.

- Perception 15, Instinct +2 (65–80 % pour le Chasseur selon sa progression). Repérer la quatrième main donne +2 à la première esquive du duel, réussie ou ratée. Ce bonus se cumule avec le +4 contre une attaque puissante. En cas d’apaisement, le chasseur reconnaît la main et ne recule pas. La fiole reste nécessaire.
- Intelligence 12. Repenser aux trois jours de l’ordonnance permet de demander à Constance depuis combien de temps les malades attendent. Après cette tentative, même ratée, le chasseur ne revient pas une seconde fois sur la marchande au seuil.
- Éloquence 12. Éléonore confie avoir appelé son père quand le Sonneur l’a attrapée.

### Dialogue contextuel

Au jour 4, Persuader (Éloquence 12) permet de se faire expulser sans le livre par le garde ou de retarder les deux hommes à la porte sud. Un échec coûte un tour. La tentative est unique par combat. Le garde peut sauver la face devant sa femme même après avoir refusé une sortie discrète.

Le dialogue est une septième action réservée aux adversaires capables de comprendre le chasseur. Chaque rencontre détermine quelles options sont disponibles et les conséquences narratives de chaque issue.

| Option | Condition | En cas de réussite |
|---|---|---|
| Intimidation | Jet de Force | L’adversaire prend la fuite. |
| Persuasion | Jet d’Éloquence | L’adversaire accepte une trêve. |
| Corruption | Payer la somme d’or demandée | L’adversaire laisse partir le chasseur. |
| Reddition | Adversaire affaibli et jet d’Éloquence | L’adversaire dépose les armes. |

Chaque option peut être tentée une seule fois par combat. Un échec consomme le tour et laisse les autres options disponibles si leurs conditions sont remplies. Certaines informations obtenues pendant l’enquête permettent de réussir sans jet.

Un adversaire qui possède strictement moins de 30 % de ses PV maximum est plus facile à convaincre. Par exemple, un bandit à 5 PV sur 20 bénéficie de cet assouplissement, mais à 6 PV sur 20 le seuil n’est pas franchi. L’apaisement du Sonneur reste un choix avant le duel.

## Le registre du manoir Veyr

| Approche | Condition pour obtenir le registre |
|---|---|
| Persuasion | Réussir un jet d’éloquence. |
| Intimidation | Réussir un jet de force. |
| Infiltration | Réussir un jet d’agilité. |
| Négociation | Renoncer aux 150 couronnes encore dues en échange du registre. |
| Confrontation | Présenter les preuves obtenues auprès du prisonnier. |
| Confiance | Avoir gagné la confiance de Gaspard. |

Les six voies donnent le même document. Le seuil est de 12 pour la persuasion et l’infiltration, de 15 pour l’intimidation. La copie de l’ordre suffit comme preuve. Parler du garçon sans avoir copié l’ordre peut révéler le brouillon, mais ne donne pas le registre. Retenir la manière dont le chasseur l’a obtenu pour adapter les réactions ultérieures de Gaspard. La négociation, les preuves et la confiance suffisent sans jet supplémentaire.

Si le chasseur désarme le garde, les renforts le contraignent à sortir sans le livre. En cas de fuite, il le laisse sur la table. Une capture lui permet encore de négocier avec Gaspard.

Le joueur peut quitter le manoir sans le registre et poursuivre l’aventure. Dans ce cas, il ne pourra pas restituer les 1 842 noms et la fin « Le poids de la vérité » sera inaccessible.

## Les objets personnels comme ancrages mémoriels

Un objet lié à un souvenir personnel peut permettre à un disparu de retrouver brièvement son identité. Cette reconnaissance ne guérit pas la substitution.

Sur la route du sud, aider le vieil homme à se relever ou le raccompagner permet d’obtenir son médaillon. À Karn, la rencontre a lieu dans tous les cas. Si le chasseur possède le médaillon, proposer « Lui montrer le médaillon » après la réplique sur les remèdes.

### Conséquence dans l’épilogue

Le choix de montrer le médaillon active le marqueur `medaillon_montre_karn`. Posséder l’objet seul ne suffit pas. Si la fin permet le retour du vieil homme, une page du grimoire précédant l’écran de fin affiche l’un de deux paragraphes, selon la présence ou l’absence du marqueur. Si le vieil homme ne revient pas, omettre ces deux paragraphes.

Chaque rencontre de ce type reste indépendante. Aucun compteur de mémoire, jet de dés ou embranchement supplémentaire de la fin principale.

### Perrine

Au [matin du jour 3](09-Refuge.md#matin-du-jour-3--la-sacoche), prendre la sacoche active `sacoche_perrine`. La laisser ou examiner le courrier seul ne donne rien. À [Karn](05-Chapitres.md#la-lettre-de-perrine), seule la restitution retire l’objet et active `souvenir_perrine`. Le garder ne procure aucun avantage. La réplique sur le chien des Roux exige à la fois `souvenir_perrine` et `courrier_examine`. En quittant Perrine, `lettre_perrine` signale qu’Éléonore garde la demande de secours. Le choix du jour 5 de quitter Karn avant cette rencontre n’active aucun de ces deux nouveaux souvenirs.

Dans la fin anticipée **Cinquante couronnes**, le chasseur remet à Berthe, sous pli fermé pour Gaspard, la lettre qui lui a permis de reconnaître l’écriture d’Éléonore. La confirmation retire `lettre_eleonore` de l’inventaire. La lettre des trois disparitions reste chez Ysilde. Si le chasseur a la sacoche, il la confie à Berthe avant de partir. À l’entrée de l’épilogue, `sacoche_perrine` vaut zéro. Ce geste ne déclenche pas `souvenir_perrine`.

Dans les deux relèves et la fin de vérité, `souvenir_perrine` sélectionne [la scène de la bière](05-Chapitres.md#le-retour-de-perrine). Sinon, employer le paragraphe sans sacoche. Berthe a oublié Perrine dans les deux cas.

### Constance

Au manoir, pendant la conversation sur Constance, proposer « Laisser les questions de côté et écouter Gaspard ». Ce choix donne la [boîte à musique](Personnages/Gaspard.md#la-boîte-à-musique) sans jet de dés, condition de caractéristique ni seuil de confiance. L’obtention de la boîte est indépendante de celle du registre.

Posséder la boîte reçue de Gaspard débloque le choix « Ouvrir la boîte à musique » au clocher. Faire entendre la berceuse à Constance active le marqueur `souvenir_constance`. Dans les deux relèves, Constance survit avec de graves séquelles. Le marqueur lui rend le deuxième refrain. Dans la fin de vérité, il préserve aussi des bribes de vie familiale. Aucun jet de survie.

## Le jugement d’Aldren

Dans « Le poids de la vérité », proposer deux réponses sans jet de dés. « Dénoncer Aldren » active `aldren_denonce`. « Lui laisser une chance de réparer ses fautes » laisse ce marqueur inactif. Après le choix, seul le paragraphe d’Aldren varie. Le départ de la couturière et de son fils reste inchangé.

## Éléonore aux côtés du chasseur

Des catacombes aux retrouvailles avec Constance, Éléonore intervient dans les dialogues et les scènes de récit. Sa présence ne demande aucune gestion de compagnon. Si le joueur affronte le Sonneur, le duel conserve ses règles habituelles.

## Rencontres liées à l’enquête

Chaque ligne décrit une situation possible. Les chemins se rejoignent après la rencontre. Aucun nombre de combats n’est imposé. Les rencontres du gué et du poste se jouent sur la trame commune dès que le chasseur reste au jour 3.

| Moment et lieu | Enjeu | Résolution et conséquence |
|---|---|---|
| Jour 1 · Route du sud, après la charrette | Un sanglier s’apprête à charger. | Réussir le galop ou se battre. En cas de défaite, rejoindre Brumeval avec 12 PV. |
| Jour 2 · Charrette sur la route du sud, détour facultatif | Des bandits font payer le passage aux familles qui fuient. | Combattre, payer, intimider ou négocier. Le survivant peut témoigner au village même si le chasseur évite la route. Garder intact le premier choix du prologue. |
| Jour 3 · Maison de Lise, facultatif | Des pillards comptent sur l’oubli des voisins pour vider la maison. | Les affronter, les faire fuir en appelant la garde ou citer Lise et ce qu’elle a laissé dans la maison. S’ils partent, rendre ses affaires à Lise. Elle pourra les emporter en quittant le village. |
| Nuit 3 · Gué | Un appelé risque de se noyer. | [Secourir Aubin](08-Memoire.md#au-gué) par une intervention ou une preuve. La scène utilise les choix narratifs. Aucun tour de combat contre un civil. Aider Colin est consigné dans son rapport. |
| Jour 4 · Manoir, voie de l’infiltration | Un garde surprend le chasseur dans les archives. | Se rendre, parlementer ou combattre pour s’échapper. En cas d’arrestation, revenir devant Gaspard avec les autres approches encore disponibles. Aucune septième méthode d’obtention du registre. |
| Jour 4 · Sortie du domaine | Les hommes du doyen cherchent à retrouver Éléonore avant le chasseur. | Les égarer en invoquant les voitures de la route du sud, citer la copie de l’ordre (Intelligence 15, +2 pour Esprit analytique et +2 pour le nécessaire d’investigation, cumulables), les soudoyer ou les affronter. Mortemer soupçonne déjà Karn. Un revers donne de l’avance aux hommes du doyen. Même retardés, ils sont devant les grandes portes à la nuit 17. Ils surveillent les sorties avec interdiction d’entrer. Les empreintes des appelés mènent à la brèche dans tous les cas. |
| Jour 5 · Poste ou lisière | Marrek doit décider ce que vaut un ordre qui met ses soldats en danger. | [Confrontation avec Marrek](Personnages/Marrek.md#le-poste-de-garde--jour-5). La variable `issue_marrek` retient le refus public (`refus`), la demi-heure (`delai`), le retrait (`retrait`), l’arrestation volontaire (`arrestation`) ou l’affrontement (`combat`). Au poste, initiative normale. En forêt, tout personnage avec au moins 6 en Perception agit le premier. Poser son épée avant le combat préserve les PV. Après une défaite non mortelle, le chasseur reprend connaissance avec 5 PV. Dans les deux cas, il reprend ses affaires et fuit par les écuries. |
| Jour 6 · Seuil du clocher | Comprendre qui appelle à l’aide. | Apaiser le Sonneur avant le duel ou le vaincre. Les deux réponses sont développées ci-dessous. |

**Suivi minimal.** Mémoriser le secours au gué, la confidence militaire et la découverte de l’ordre de détention. Dans le tiroir de l’antichambre sous l’église, accessible par le dialogue ou l’infiltration, le chasseur peut lire sur le billet signé du doyen « Garder le garçon sous clé. Porter son nom au relevé des disparus. » Il peut en recopier les mots dans son carnet. Au poste, la feuille de service se lit sur place. Conserver une seule issue pour Marrek, parmi refus public, délai, retrait, arrestation volontaire et affrontement. À la sortie des écuries, mémoriser séparément `passage_ecuries = 1` après une arrestation volontaire ou une défaite. Une victoire ou la reddition des gardes laisse le chasseur libre de partir aussitôt. Seul le refus public de Marrek fait de lui un témoin à l’audience. Les hommes de la patrouille privée témoignent séparément. Aucun compteur de loyauté ni pilote de compagnon.

**Parcours sans combat.** Réussir le galop devant le sanglier (Agilité 13), éviter les détours, obtenir le registre par la confiance ou le troquer contre le solde, égarer la patrouille, revoir Ysilde, utiliser le rapport du gué auprès de Marrek et présenter le remède au Sonneur. Avoir décliné une quête annexe ne ferme jamais cette voie.

## Un combat final évitable

Au seuil du clocher, proposer le combat. Si le chasseur possède le remède d’Ysilde et sait que les fondateurs ont abandonné les malades de Karn en emportant les réserves, proposer aussi « Présenter la fiole et répondre à l’appel ». Ce choix apaise le Sonneur sans jet de dés. Le chasseur récupère la fiole.

Au jour 6, l’enquête chez Ysilde a établi l’abandon si le chasseur porte le registre et sa fiole. Au [seuil](../Apercus/Grimoire/lecture_i4_seuil.png), le crâne signale le duel mortel. La fuite et le dialogue sont indisponibles une fois engagé. Le dernier récit se lit dans le livre. La revanche rétablit l’état précédant le premier assaut. En partie normale, la sauvegarde automatique du seuil permet aussi de reconsidérer l’affrontement. La sauvegarde manuelle reste indépendante.

La victoire et l’apaisement conduisent à la même scène. Les conditions propres à chaque fin restent inchangées. Un joueur qui possède le registre et le remède peut encore libérer les morts après avoir gagné le combat.

## Le retour avec Éléonore

Proposer « Rentrer à Brumeval avec Éléonore » dès les retrouvailles, avant le Sonneur, puis parmi les choix du clocher, y compris après un refus du successeur ou un retrait devant les chaînes. Aucun jet, objet, allié ou niveau de confiance requis. Ce choix mène à « Le mercenaire ». La renonciation au solde modifie uniquement le paiement.

## Le consentement du successeur

Parmi les [trois choix sous l’église](Personnages/Successeur.md#les-trois-choix-sous-léglise), seul l’encouragement à accepter la charge conduit le jeune homme à Karn. Distinguer dans les épilogues le garçon jamais rencontré, celui qui attend en cellule après la promesse, celui qui a retrouvé sa mère et celui qui a accepté le voyage. Sans sa venue, masquer la demande de relève. Sa présence débloque la demande. Seul son accord explicite devant Constance déclenche « Le gardien du pacte ». Après son tête-à-tête avec Constance, il demande au chasseur de dire lui-même à sa mère où il restera et qui lui a demandé de la relever. Si le chasseur le promet, le garçon accepte à voix haute. Le jeu distingue la promesse du chasseur (`parole_couturiere`) et l’accord du garçon (`accord_garcon`). Cette promesse engage le joueur et le récit l’honore au retour.

Sans cette promesse, le garçon dit non. `refus_garcon = 1` retire la demande de relève et laisse toutes les autres options disponibles. Au retour sur la page, sa réaction reste prioritaire sur le rappel de la vision, même si `chaines_vues = 1`. Revenir aux chaînes redonne l’avertissement. Se raviser avant de poser la question ne vaut pas refus. Pas de jet de persuasion.

## Le rituel de libération

Le registre complet et la fiole ouvrent [le pari du clocher](05-Chapitres.md#au-clocher--le-pari). L’accès aux portes est établi sur le chemin commun. Avant confirmation, annoncer la perte de la possibilité d’une relève dès la première réponse. Garder le retour, le volontariat, le choix des chaînes et, s’il est présent, la demande au jeune homme. Une fois le rite choisi, enchaîner la lecture des noms, l’ouverture des portes et la remise du remède. Le joueur tourne les pages à son rythme. Aucun jet, aucune dépense de destin, aucun changement de gardien entre les étapes. Les choix d’épilogue restent disponibles après la libération.

## Les chaînes au clocher

Pendant l’enquête, les archives et les dialogues indiquent que les chaînes retiennent les souvenirs des morts. Même si le joueur manque tous ces indices, le premier contact déclenche la vision complète, sans jet de dés. Le contact ne brise rien.

Après la vision, nommer les personnes menacées, y compris le chasseur, Constance, Éléonore et les membres absents de la communauté avant de proposer les deux choix. Laisser les chaînes intactes ramène aux autres actions du clocher. Seul le choix explicite de les briser déclenche « Le Silence de Brumeval ». Si le joueur revient sur sa décision plus tard, conserver l’avertissement avant toute rupture.

## Conséquences à explorer

- Une preuve convaincante peut dispenser d’un jet. Une promesse tenue peut changer le prix demandé.
- Un crochetage raté attire un garde. Une défaite peut entraîner une capture ou la perte d’un objet. Réserver la mort aux risques que le joueur peut comprendre.

L’aventure vise 2 à 3 heures en ligne directe, 3 à 4 heures pour une première partie classique et 4 à 5 heures en exploration approfondie. Le [découpage des dix détours](12-Quetes-annexes.md) propose quatre rencontres où le combat est évitable, dont la charrette et la maison de Lise déjà comptées ci-dessus. Prévoir un entraînement facultatif avant le péage, hors progression et sans dépense. Les [simulations de combat et de budget](13-Equilibrage.md) servent à choisir les ennemis et les occasions de se soigner. Les règles de dégâts restent inchangées.

## Appartenance et carnet

Suivre l’intégration du héros par des signes narratifs, sans jauge visible. Le carnet reste fiable. Le chasseur y consigne ce qu’il a vu ou entendu, sans anticiper une découverte. « De ma propre main » reste sa seule lacune. Voir [les règles de mémoire](08-Memoire.md).

Dans la fiche (I), l’onglet **Carnet** rouvre la liste de la dernière rubrique consultée pendant la partie. Les intercalaires de droite apparaissent avec la première note de chaque rubrique. Le titre reste lisible sur chacun et l’intercalaire actif dépasse davantage.

- **Les gens** réunit les 18 personnes rencontrées ou nommées du prologue à la fin du chapitre I. Le vieil homme de la route prend le nom d’Anselme au témoignage de la voisine. Les mêmes fiches s’enrichissent jusqu’au choix du clocher et dans les scènes jouables qui suivent. Le chasseur conserve ses premières observations et ajoute les réponses dans l’ordre où il les apprend. Seuls les rappels et les états évoluent, notamment la cachette du garçon, la sacoche de Perrine et le message à Marrek.
- **Les pistes** conserve les sonneries du Sanglier boiteux, la charrette, le moulin, « De ma propre main » et les autres pistes, y compris celles des chapitres suivants.
- **Mes affaires** regroupe le contrat, le péage et la forge.

Les retrouvailles à Karn rejoignent Germain, Anselme et Colin. Le gué se partage entre Aubin et Colin. La malle, la cellule et le courrier rejoignent respectivement Lise, le fils de la couturière et Perrine. Les sept noms restent ensemble dans « Dix-septième appel ». Le chasseur ajoute « Sans oignons. » en arrivant au ravin. « Les pommes rouges » ne donne aucun nom à la petite de l’étal. Hugues et Margot restent dans « Le moulin ».

Les questions facultatives à Mortemer et Ysilde inscrivent respectivement `mortemer_releve` et `ysilde_peur`. Si une ancienne partie ne les a pas enregistrées, le carnet ne suppose aucune réponse. Sans `journal_read`, les notes connues à la reprise sont lues. Avec cet historique, une fiche enrichie peut retrouver sa plume une fois. Seules les notes encore affichées comptent pour les intercalaires.

Les fiches s’affichent sans défilement, en corps 26 au minimum. Les plus longues utilisent davantage de largeur et un interligne resserré. Toute coupe du texte doit être validée par l’auteur.

Ouvrir une note à la souris ou au clavier. « Liste » ou un nouvel appui sur l’intercalaire actif ramène au sommaire de la rubrique. Précédente et Suivante restent dans la rubrique, y compris au-delà de dix-huit entrées. Les pages tournent sans défilement. Aucune entrée cachée ne laisse de place réservée.

La scène et les variables déterminent les lignes de chaque fiche, y compris avant le choix qui enregistre un fait. `exercice_apres_grille` conserve l’ordre des observations sur Colin quand le chasseur revient s’entraîner après le cimetière. Une plume signale les notes nouvelles ou modifiées et les rubriques qui en contiennent. L’ouverture de la note enregistre sa version dans `journal_read`, séparément des variables du récit. Une ancienne sauvegarde considère comme lues les seules notes déjà accessibles au chargement. Aucune lecture ne conditionne un choix.

Après l’engagement dans une des quatre fins du clocher, les scènes marquées `epilogue` masquent la fiche et ses actions. Le menu de sauvegarde reste accessible.

## Option reportée · Blessures persistantes

**Hors de la version actuelle.** Proposition conservée pour une éventuelle réévaluation. Ces effets sont exclus des calculs et de l’équilibrage actuels.

Un événement narratif, une défaite ou un échec critique pourrait entraîner une blessure indépendante des PV.

| Blessure | Effet envisagé |
|---|---|
| Bras blessé | −2 en Force |
| Jambe blessée | −2 en Agilité |
| Commotion | −2 en Intelligence |
| Œil blessé | −2 en Perception |
| Cicatrice impressionnante | +2 aux tentatives d’intimidation, de façon permanente |

Une variable identifierait l’unique blessure pénalisante active. La caractéristique effective resterait au minimum à 1. Les potions restaureraient les PV sans guérir la blessure. Ysilde pourrait la soigner. Certains paragraphes et dialogues pourraient en tenir compte. La cicatrice constituerait un bonus narratif distinct.
