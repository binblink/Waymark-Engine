# Revue technique de Waymark Engine

**Décision recommandée — suspendre la diffusion Windows jusqu’à correction du démarrage et des entrées pendant les transitions.** La démo fonctionne depuis les sources. L’export Windows testé plante avant le premier choix. Un changement d’une ligne a permis de démarrer la copie exportée.

## Ce qui fonctionne

Le projet Godot comporte 21 scripts GDScript et 11 scènes Godot. Le contenu est réparti entre un manifeste et quatre fichiers de scènes narratives. Le démarrage passe par [GameDemo](Waymark-Engine-main/scenes/story/game_demo.gd#L16), qui relie le livre, le contrôleur narratif, les dés et les écrans de jeu.

- Les règles de combat, les conditions et les effets sont isolés dans des classes testables sans interface. Le contrôleur de partie porte les variables et les indicateurs, tandis que le chargeur global conserve le scénario.
- Le livre délègue sa présentation à une ressource de thème. Les auteurs peuvent modifier le contenu JSON sans toucher au code de présentation.
- Le duel, les jets de chance et la victoire fonctionnent depuis les sources. Les cinq fins de la démonstration des conditions ont été atteintes par clics simulés, en laissant les transitions se terminer.

## Périmètre jouable

Le [manifeste](Waymark-Engine-main/story/story.json#L3) démarre sur `test_combat_intro`. Les 27 scènes forment quatre groupes sans liaison entre eux. Le décompte suit les destinations déclarées, sans supposer que toutes les conditions puissent être satisfaites.

| Entrée | Scènes | Parcours |
|---|---:|---|
| `test_combat_intro` | 4 | Départ actuel, duel et deux issues |
| `test_debut` | 12 | Clé, levier, garde et cinq fins |
| `intro` | 4 | Deux branches qui aboutissent à une impasse |
| `rencontre_gobelin` | 7 | Jet de caractéristique, fuite et fins |

Cette organisation convient à des démonstrations indépendantes. Pour présenter une aventure continue, il faudra choisir une entrée, relier les groupes voulus et initialiser les caractéristiques correspondantes. L’exemple avancé lit `vie`, `force` et `agilite` sans les initialiser. En le lançant seul, l’agilité vaut zéro et une blessure de trois points conduit à la branche mortelle.

## Défauts reproduits, par priorité

### 1. Bloquant — l’export Windows plante au démarrage

Dans [double_page_grimoire.tscn](Waymark-Engine-main/scenes/book/layouts/double_page_grimoire.tscn#L59), le livre ajoute `StoryText` et `ChoicesContainer` sous une instance de `PageFlipPanel`. Dans le paquet exporté, [la recherche des deux nœuds](Waymark-Engine-main/scenes/book/layouts/double_page_grimoire.gd#L34) échoue. L’exécutable Windows de production se termine avec le code `-1073741819`. Les cinq fichiers JSON sont bien présents dans le paquet.

**Correction vérifiée sur copie** — ajouter cette déclaration en fin de `double_page_grimoire.tscn`.

```ini
[editable path="RightContent/PageFlipPanel"]
```

Avec cette seule modification des sources, l’exécutable termine le test de démarrage de 100 images avec le code 0. Un test du paquet instrumenté permet aussi de sélectionner le premier choix et de terminer le duel. Conserver un test d’export qui vérifie la présence du texte et du premier bouton.

### 2. Élevée — les choix du livre restent actifs pendant le combat et après la fin

Sélectionner « Se préparer au combat », jouer un round, puis appuyer sur Entrée quand la proposition de chance s’affiche. L’ancien bouton du livre reprend la main. Le gobelin est passé de 7 à 9 points d’endurance et le journal s’est vidé. Après la victoire, un clic à droite de la carte de fin, en (970, 480) dans une fenêtre de 1280 × 720, a relancé le duel derrière la carte. Après « Recommencer », le panneau de combat restait visible.

[Le contrôleur](Waymark-Engine-main/scripts/story/narrative_controller.gd#L133) conserve les choix précédents quand il entre en combat ou affiche une fin. [Le fond de fin](Waymark-Engine-main/scenes/story/end_screen.tscn#L39) laisse passer les clics. Autoriser les choix uniquement pendant la lecture, libérer le focus du livre, absorber les clics hors de la carte et réinitialiser les panneaux au redémarrage. Vérifier les entrées clavier et souris séparément.

### 3. Élevée — une validation rapide saute une page et bloque les clics

Dans `test_debut`, cliquer sur le premier choix puis appuyer sur Entrée dans les 100 ms suivantes. Le parcours atteint `test_porte` sans laisser choisir l’effort. Le clic suivant reste sans effet.

[PageFlipPanel](Waymark-Engine-main/scenes/book/page_flip_panel.gd#L51) mémorise le filtre de souris à chaque animation. Si une seconde animation arrive avant la fin de la première, elle mémorise puis restaure `MOUSE_FILTER_IGNORE`. Conserver le filtre initial tant que la transition reste active et n’accepter aucune nouvelle validation avant `flip_finished`, y compris au clavier.

### 4. Élevée pour les auteurs — le dé narratif ignore le nombre de faces

Dans l’exemple du gobelin, remplacer le dé par `1d6`, fixer la difficulté à 7 et laisser la force à zéro. Le scénario passe la validation. Avec `seed(12345)` avant le jet, le résultat observé est 17 et le joueur gagne. L’exemple livré utilise `1d20` et masque donc ce défaut.

[Le contrôleur](Waymark-Engine-main/scripts/story/narrative_controller.gd#L89) appelle le dé sans lui transmettre les bornes. [Le composant](Waymark-Engine-main/scenes/dice/dice_roller.gd#L13) conserve sa plage de 1 à 20. Configurer les bornes avant chaque jet, refuser les dés sans face et les formats non pris en charge. Tester deux jets successifs de tailles différentes. Les deux dés du combat sont configurés séparément.

Les champs `effects` et `flag` d’un choix avec `roll` sont aussi acceptés mais ignorés. Définir leur ordre d’application ou signaler cette combinaison à l’auteur.

### 5. Élevée pour les auteurs — certaines données invalides interrompent la validation

Avec `choices: [null]` ou une chaîne à la place du dictionnaire `roll`, [StoryValidator](Waymark-Engine-main/scripts/story/story_validator.gd#L21) déclenche une erreur GDScript et renvoie un dictionnaire vide. [Le démarrage](Waymark-Engine-main/scripts/story/narrative_controller.gd#L45) attend les clés `errors` et `warnings`. Une condition incomplète dans un bloc de texte passe aussi sans diagnostic.

Contrôler le type des collections et de leurs éléments avant tout accès, dès le chargement. Valider aussi les blocs de texte et les fins. Toujours renvoyer les deux listes, avec le fichier, la scène et le champ en cause.

### 6. Moyenne — « Continuer » peut ouvrir une page vide en boucle

Les deux branches de [l’introduction](Waymark-Engine-main/story/scenes/intro.json#L41) rejoignent `scene_suite`, sans destination. Le validateur émet un avertissement au lancement de la démo de combat, car tous les fichiers sont chargés. Dans l’introduction, la flèche conduit à l’identifiant vide et reste affichée.

[Le contrôleur](Waymark-Engine-main/scripts/story/narrative_controller.gd#L155) suit aussi ce chemin quand les conditions masquent tous les choix. [Le validateur](Waymark-Engine-main/scripts/story/story_validator.gd#L41) ne contrôle pas la destination de repli si des choix sont déclarés. Donner une fin explicite à l’introduction, vérifier chaque destination déclarée et signaler toute absence de sortie au moment de jouer.

## Entretien et prochaines étapes

1. Corriger l’export et verrouiller les entrées pendant les combats, fins et transitions. Rejouer les trois reproductions sur le paquet exporté.
2. Automatiser les cinq fins conditionnelles, les bornes des dés, les erreurs de structure JSON et les impasses. Les fichiers `test_*.json` fournissent des scénarios réutilisables. Aucune suite automatisée n’est fournie.
3. Documenter le format de scénario et le lancement des démos. Trois images référencées sont absentes (`ruines_karn.png`, `couloir_ruines.png`, `gobelin.png`). Le moteur affiche un avertissement et poursuit la lecture. Le menu principal et les sauvegardes sont explicitement différés dans [EndScreen](Waymark-Engine-main/scenes/story/end_screen.gd#L4).

## Méthode et limites

Revue des fichiers locaux, import sans cache, essais Godot 4.7.1 sans affichage, événements clavier et souris simulés, données de test en mémoire et export Windows x86-64 sur copie temporaire. Aucun préréglage d’export n’était fourni. Le test utilise un préréglage Windows Desktop incluant toutes les ressources. Aucun fichier du projet Godot n’a été modifié. Le rendu graphique, les autres plateformes et l’historique Git n’ont pas été évalués. La copie fournie ne contient pas de dépôt Git.

Godot a également signalé une erreur de lecture du magasin de certificats Windows, y compris lors des essais réussis. Le premier import n’a pas pu enregistrer les préférences globales de l’éditeur. Les essais suivants ont utilisé des préférences temporaires.
