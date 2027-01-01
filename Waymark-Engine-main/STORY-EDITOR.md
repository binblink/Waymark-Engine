# Créer une histoire avec Story Editor

Ouvre le project.godot de ce dossier. Si Story Editor est absent, vérifie que le plugin est actif dans les paramètres du projet, onglet Plugins.

## Tester rapidement Les Cloches de Karn

Ouvre `res://Tester_Karn.tscn` et appuie sur **F6** pour lancer la scène courante. Le test commence sur la carte du jour 2. La liste en haut à droite donne accès au péage, au combat, à la forge et au moulin avec les affaires du marché. Pour essayer le marchandage, choisis « Forge · négocier une épée ». Le Chasseur arrive avec son épée ordinaire. « Prologue · le sanglier » donne accès au choix entre le combat et le galop. « Prologue · la charge » lance directement le duel. **F3** reprend le point de départ sélectionné avec ses choix d’origine. **F2** masque ou réaffiche les commandes. **F5** lance toujours la partie normale.

Pour vérifier l’économie sans refaire les chapitres, utilise **Péage · les trois reçus**, **Forge · remise du Chasseur**, **Lise · la caisse gardée** et **Ysilde · les douze couronnes des loups**. Ces départs simulent les conditions utiles. La remise met le Chasseur devant une offre à 37 couronnes avec exactement 37 en poche. Au gué, le chasseur peut payer la potion et se faire soigner dans les deux ordres.

**Forge · acheter sans jet** place le Chasseur devant le comptoir avec 61 couronnes et les deux commandes sauvées. Il peut payer 52 couronnes ou tenter de négocier. **Karn · l’homme au seau** ouvre directement la rencontre avec Germain.

Pour essayer la rencontre à Karn, commence par **Anselme · la manche et la fiole**, **Anselme · jusqu’à sa porte** ou **Anselme · sans médaillon ni fiole**. Le second départ conserve le médaillon et laisse le remède chez Ysilde. **Colin · le rempart**, **Les pommes rouges** et **L’entrée des catacombes** permettent de reprendre plus loin. La commande `godot --headless --path . res://tests/detours_test.tscn -- --karn` vérifie les variantes et la reprise.

Le test ciblé des achats se lance avec `godot --headless --path . res://tests/detours_test.tscn -- --economie`.

Le test ciblé des détours des jours 2 à 4 se lance avec `godot --headless --path . res://tests/detours_test.tscn`. Il part du marché et vérifie aussi la reprise de sauvegarde et le lendemain.

Le lanceur fonctionne dans Godot et désactive la sauvegarde de la partie. Les points de départ proviennent de parcours joués par le test du prologue. Chaque entrée correspond à une première arrivée dans la scène sur un parcours donné. Changer d’entrée remplace donc les choix en cours. Pour tester une conséquence précise, lance la scène du choix puis joue la suite.

Pour contrôler une nouveauté depuis le dossier du projet avec Godot en ligne de commande, utilise par exemple `godot --headless --path . res://Tester_Karn.tscn -- --scene=i1_carte --verify`. Remplace `i1_carte` par une clé de `tests/karn_checkpoints.json`. Sans `--headless`, le contrôle de la carte produit une capture par repère dans `.godot/trajet_*.png`.

Après une modification des choix en amont ou l’ajout de scènes aux parcours automatisés, régénère les points avec `godot --headless --path . res://tests/prologue_test.tscn -- --checkpoints`. Le test complet écrit le fichier uniquement si ses contrôles passent. Vérifie les raccords du nouveau parcours avant de le proposer dans la liste.

## Configurer le jeu

Dans **Projet et modules**, sélectionne la première scène et le titre dans **Jeu**. Choisis un identifiant de sauvegarde différent pour chaque histoire. L’emplacement manuel garde son ancien nom. Avec les sauvegardes et l’enregistrement automatique activés, chaque nouvelle scène de lecture est enregistrée séparément dans le fichier suffixé `_auto`. La scène de départ est enregistrée si le personnage a un profil. Le combat et l’écran de fin ne remplacent pas cette sauvegarde.

Dans le JSON, place `"ending_choice": true` sur la décision qui précède une fin. Elle dispose de son propre emplacement `_choice`. Marque chaque scène intermédiaire jusqu’à l’épilogue avec `"ending_path": true`. Dans le bloc `end`, renseigne `return_choice` avec l’identifiant de la décision. Le bouton **Revenir au choix** restaure les variables et les marqueurs de cette partie. Le premier passage ordinaire après la décision interrompt ce lien.

Dans **Interface**, choisis Grimoire ou Terminal. Les deux utilisent les mêmes scènes et les mêmes choix. Règle la couleur du terminal ou le papier et l’encre du livre. Les animations de lecture peuvent être désactivées.

Dans **Bibliothèque**, associe une image du projet à un identifiant comme garde. Utilise @garde dans les scènes qui partagent ce portrait. Changer l’image du catalogue suffit pour toutes ces références. Dans **Son**, choisis les fichiers audio du projet. Chaque scène peut définir sa propre musique et son son d’entrée.

## Créer un objet et une porte verrouillée

1. Dans **Inventaire**, crée un objet cle avec une quantité initiale de 0. Pour réutiliser une variable numérique existante, choisis **Afficher dans la fiche** dans **Variables**.
2. Sur la scène de découverte, ouvre **Règles de la scène**. Sur le choix de ramassage, ajoute un effet add de 1 sur cle.
3. Sur le choix d’ouverture de la porte, ajoute une condition qui exige cle supérieur ou égal à 1. Pour consommer la clé, ajoute un effet sub de 1.
4. Utilise **Valider**, puis **Jouer cette scène**. Pour tester la porte directement, donne à cle la valeur 1 dans **Variables → Valeurs de test uniquement**. Retire cette valeur pour essayer sans clé.

Pour tester le début du chapitre II, sélectionne **Chapitre II · le petit déjeuner**. Le raccourci **Perrine · la sacoche** permet de comparer les quatre parcours avec ou sans examen du courrier, en emportant ou en laissant la sacoche. Les raccourcis suivants reprennent un parcours enregistré. Pour conserver tes propres choix, poursuis la lecture sans changer de raccourci.

Depuis **L’avance · décider du contrat**, essaie le départ puis confirme pour lire « Cinquante couronnes ». Tu peux encore te raviser sur la page de confirmation. Si tu restes, les deux réponses à Ysilde donnent des notes différentes dans le carnet. Utilise **F3** pour rejouer depuis le raccourci sélectionné.

**Lise · la malle sur le perron** permet d’intervenir ou de passer son chemin. Pour essayer directement le combat, choisir **Lise · combat dans la ruelle**.

**Jour 3 · sur la place** ouvre la carte après la rencontre avec les pillards. Elle donne accès au moulin, au lavoir, à l’atelier et à l’église. **Aldren · la cuillère** ouvre la visite sous l’église. **Vers le gué** rappelle les visites encore possibles. **La couturière · entendu sans copie** simule un départ après avoir entendu le garçon sans entrer ni recopier le billet. **Colin · le registre** reprend sur la berge. **Nuit 16 · chez Ysilde** ouvre l’arrivée à la cabane. Pour comparer les deux réponses du chasseur avec l’ordre de Mortemer en main, choisir **Ysilde · après l’évasion** ou **Ysilde · après le prisonnier**. **Le sauvetage au gué** reprend à la rivière.

En partie normale, **Reprendre la partie** charge l’enregistrement automatique. Si celui-ci existe, signer un nouveau contrat demande confirmation. Annuler laisse la partie intacte. La sauvegarde manuelle est indépendante.

## Ajouter une indication sous un choix

Dans le JSON du choix, ajoute le champ facultatif `"hint": "Puissante · dégâts × 1,5"` à côté de `"text": "Frapper fort"`. Le grimoire affiche cette indication en plus petit et en doré sur la deuxième ligne du bouton. Elle ne modifie aucun jet. La difficulté affichée tient déjà compte de `roll.modifier`. Pour vérifier le résultat, ouvre `Tester_Karn.tscn`, lance **F6** et sélectionne **Colin · attaque**.

Pour expliquer un renoncement, `"hint_if_available": "i1_corde"` sur un choix affiche son indication uniquement si un autre choix visible mène à cette destination.

### Transitions de lecture

- `"turn_page": true` sur la scène ou le choix remplace le bouton par la flèche quand une seule option reste visible. La flèche applique les effets du choix. Conserve un bouton explicite avant un combat ou une dépense.
- `"join_next": true` sur une transition simple avec `next` enchaîne son texte avec celui de la scène à choix suivante. Le grimoire pagine le tout ensemble. La sauvegarde reste sur la transition jusqu’au choix. Réserve ce raccourci à deux passages de lecture, sans événement intermédiaire. Voir `i1_retour_forge` et `i1_etabli`.
- Ajoute `"choices_only": true` à cette transition pour ne reprendre que les options disponibles. Après un essai à la forge, le joueur lit ainsi la réaction et peut aussitôt essayer une autre solution.

## Conserver une offre dans le JSON

Dans `story/scenes/forge.json`, le jet fixe `tarif`. Une `condition` sur l’effet suivant applique la remise quand les deux commandes sont sauvées. Les effets se lisent dans l’ordre. Le résultat critique remplace le prix ordinaire avant d’appliquer sa propre remise.

Pour comparer la bourse au tarif, utilise `{"var":"couronnes","op":"gte","value_var":"tarif"}`. Pour déduire ce même montant à l’achat, utilise `{"op":"sub","var":"couronnes","value_var":"tarif"}`. La clé `value_var` remplace `value`. Si le tarif manque, la comparaison échoue et le bouton reste caché.

Dans une scène de Karn, `"compare_weapon": "Épée longue"` permet d’afficher `{degats_actuels}` et `{degats_offre}` dans le récit. Ces valeurs reprennent la Force et l’arme du combat avant réduction par l’armure.

## Tester un dé ou un combat

Dans **Choix et règles**, utilise **Tester un dé** pour transformer un choix en jet. Indique un seul dé, par exemple 1d6, une caractéristique, la difficulté et les destinations de réussite et d’échec. Les effets communs s’appliquent aux deux résultats.

Dans **Combat**, renseigne les combattants, les variables utilisées, les images et les destinations de victoire et de défaite. En test direct, initialise les caractéristiques que les scènes précédentes auraient données au joueur.

Le test direct démarre sur la scène sélectionnée sans rejouer le chemin précédent. Les sauvegardes y sont désactivées. Pour vérifier la progression complète, lance le projet normalement avec F5.

## Créer une variante sans code

Dans **Projet et modules → Interface**, choisis Grimoire, Terminal ou Terminal ambre. Chaque thème conserve ses propres réglages après enregistrement. **Réinitialiser ce thème** restaure uniquement les valeurs du thème sélectionné.

1. Personnalise les couleurs, la taille et la vitesse de lecture.
2. Dans **Créer une variante**, donne un identifiant unique (par exemple studio_polar), un nom et un auteur.
3. **Créer le dossier du thème** écrit immédiatement une ressource dans res://themes/pack_studio_polar/. Annuler la fenêtre ne supprime pas ce dossier.
4. Applique et enregistre pour associer la variante à l’histoire. Lance le jeu avec F5.

La variante reprend la mise en page de départ. Les images et les polices restent des références aux fichiers du projet. Une variante ne constitue donc pas encore un paquet autonome à distribuer.

## Architecture des thèmes de lecture

Le catalogue détecte les ressources res://themes/<dossier>/pack.tres. Conserve un identifiant stable entre versions. Le projet enregistre la sélection dans presentation et les personnalisations dans theme_options par identifiant. Le champ api décrit la compatibilité avec le moteur, version décrit la révision du contenu. Les réglages du projet ont priorité sur les valeurs du pack. Si le thème sélectionné manque, le lecteur essaie Grimoire sans effacer la sélection.

La ressource theme_pack.gd référence un BookTheme et sa scène de lecture. La scène expose apply_theme, set_page et le signal choice_selected. Elle peut aussi exposer configure et set_headings. Les champs colors et defaults décrivent les couleurs modifiables et les valeurs initiales. Le catalogue ne gère ni les branches de l’histoire ni les sauvegardes. Une mise en page inédite demande encore une scène Godot.

Pour la distribution, utiliser uniquement des ressources Godot de confiance. Les scènes peuvent exécuter des scripts. L’export actuel embarque tous les packs du projet. Avant commercialisation, prévoir un format de distribution sans scripts pour les variantes, un contrôle des dépendances et un export limité aux contenus nécessaires. Vérifier chaque pack dans un projet vierge, puis dans le jeu exporté.

### Matin du jour 4

Dans le lanceur F6, **Jour 4 · chez Ysilde** reprend au réveil. **Jour 4 · avant les grilles** donne accès aux deux détours dans l’ordre souhaité. Trois raccourcis permettent de vérifier des variantes précises. **Lise · fouille après l’évasion** combine la libération du garçon et la perte de la malle devant les hommes du péage. **Le col · les pieds nus** reprend après un pistage réussi. **Le reçu · six couronnes** reprend après paiement. **Les deux loups · combat** simule le choix de combattre sur le sentier. Les soins facultatifs au retour consomment le soin du jour. **Vers le manoir** permet de vérifier les ressources et de revenir au marché avant de confirmer.

### Du manoir à la nuit 17

Dans Tester_Karn, **Jour 4 · les grilles du manoir** donne le choix des deux entrées. **Le registre · négociation** permet de comparer les offres. **Le garde des Veyr · combat** et **La patrouille · combat** lancent les duels directement. Pour tester leurs conséquences à la suite, partir des grilles. **Le retour chez Ysilde** et **Nuit 17 · la ligne vide** reprennent au refuge.

Pour vérifier les variantes sans rejouer les premiers jours, lancer `godot --headless --path . res://tests/detours_test.tscn -- --manoir` depuis le dossier du projet.

### Indices du premier chapitre

Dans un passage sans illustration, `handwritten_line` désigne la ligne manuscrite du texte affiché en comptant à partir de zéro, après résolution des conditions. Avec `compare_ink`, le livre affiche les deux graphies de la lettre t. Cette comparaison est conçue pour le signet français. En traduction, vérifier le mot de la lettre, le signet et le tracé ensemble.

Dans `combat.d20`, `wounded_gesture` remplace `gesture` à la moitié des PV adverses ou moins. Les deux textes annoncent le même coup puissant. Le premier conseil du sanglier et la pulsation des boutons se règlent avec `first_tip` et `defense_pulse`.

### Nom des adversaires en groupe

Dans `combat.d20`, avec `leader_portrait` activé, définir `group_singular` et `group_plural` pour personnaliser le nombre d’adversaires encore debout. La ruelle utilise « pillard » et « pillards ». Par défaut, le péage conserve « bandit » et « bandits ».
