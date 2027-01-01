# Les Cloches de Karn

Aventure narrative sous Godot 4.7.1, développée avec Waymark Engine. Cette version couvre le prologue, les quatre chapitres et les six fins. Le [choix du contrat chez Ysilde](Ecriture-Karn/02-Les-mensonges-des-vivants/01-Le-refuge.md#lavance) mène à la fin « Cinquante couronnes » ou au [retour à Brumeval](Ecriture-Karn/02-Les-mensonges-des-vivants/02-Les-portes-du-village.md). Le jour 3 est jouable jusqu’à [la nuit au gué](Ecriture-Karn/02-Les-mensonges-des-vivants/05-La-nuit-au-gue.md), avec la maison de Lise, le moulin, le lavoir, l’atelier et le retour chez Aldren.

Le [matin du jour 4](Ecriture-Karn/02-Les-mensonges-des-vivants/06-Avant-les-grilles.md) ouvre deux détours facultatifs, le bon de livraison et le sentier des bergers. La visite du [manoir](Ecriture-Karn/02-Les-mensonges-des-vivants/07-Les-comptes-des-Veyr.md) mène à [Mortemer et sa patrouille](Ecriture-Karn/02-Les-mensonges-des-vivants/08-Les-memes-egards.md). Le chapitre se termine [au refuge](Ecriture-Karn/02-Les-mensonges-des-vivants/09-Le-fond-du-flacon.md). Après la répartition des deux points, [le jour 5](Ecriture-Karn/03-La-ou-les-morts-attendent/01-Les-oignons.md) mène au poste ou à la lisière. Après Marrek, [la prime du ravin](Ecriture-Karn/03-La-ou-les-morts-attendent/02-Le-coin-de-laffiche.md) est facultative. [L’entrée dans Karn](Ecriture-Karn/03-La-ou-les-morts-attendent/03-Une-ville-en-plein-jour.md) se poursuit avec [Anselme, Colin et les pommes rouges](Ecriture-Karn/03-La-ou-les-morts-attendent/04-Le-medecin.md). Dans les catacombes, [les retrouvailles avec Éléonore](Ecriture-Karn/03-La-ou-les-morts-attendent/05-Sept-noms.md) ouvrent la fin « Le mercenaire ». Si vous restez à Karn, [le courrier de Perrine](Ecriture-Karn/03-La-ou-les-morts-attendent/06-Le-courrier-en-souffrance.md) clôt le chapitre III.

Après le troisième palier, le jour 6 mène au [Sonneur](Ecriture-Karn/04-La-derniere-sonnerie/01-Le-Sonneur.md), à [Constance](Ecriture-Karn/04-La-derniere-sonnerie/02-Sans-cloches.md) puis au [choix du clocher](Ecriture-Karn/04-La-derniere-sonnerie/03-Ce-qui-manque.md). On peut examiner l’argent ou [raccompagner Éléonore](Ecriture-Karn/04-La-derniere-sonnerie/04-Le-retour.md) avant de s’engager. Les [quatre dénouements du clocher](Waymark-Engine-main/story/scenes/fins.json) tiennent compte de l’enquête et des promesses du chasseur. Voir le [tableau des six fins](Les-Cloches-de-Karn/15-Promesses-et-fins.md) pour les conditions détaillées.

## Jouer dans Godot

1. Importer [Waymark-Engine-main/project.godot](Waymark-Engine-main/project.godot) dans Godot.
2. Attendre la fin de l’import des ressources.
3. Appuyer sur **F5** pour commencer l’aventure.

**Démo du premier chapitre.** Ouvrir [Demo_Karn.tscn](Waymark-Engine-main/Demo_Karn.tscn) et appuyer sur **F6**. Depuis la racine du dépôt, lancer `godot --path Waymark-Engine-main -- --demo` avec Godot 4.7.1 ou ajouter la fonctionnalité personnalisée `karn_demo` au préréglage d’export dédié. Le jeu normal conserve ses quatre chapitres. La démo s’arrête après la dernière page du premier chapitre et utilise ses propres sauvegardes. « Continuer » permet de relire la dernière page. Aucun transfert vers la version complète n’est configuré.

Dans le grimoire, les flèches tournent les pages de récit. Au treuil, tirez la chaîne vers le bas ou appuyez sur **Entrée** pour chaque cran. Les trois losanges sous le dessin suivent votre progression.

La première partie commence avec **Le Chasseur**. Donnez-lui un nom et signez le contrat. Une fin complète débloque le profil libre. Les anciennes sauvegardes conservent leur personnage.

Les coups puissants adverses sont annoncés et ne se suivent jamais. La garde réduit les dégâts de 70 % et permet de riposter à demi-dégâts si vous survivez à un coup puissant. L’esquive gagne +4 contre ces coups et une réussite déclenche une riposte à pleine puissance. Le sanglier du prologue commence par une charge puissante. Ce combat reste non mortel. Ensuite, une défaite est mortelle si vous commencez le combat avec un quart de vos PV ou moins, et toujours contre le Sonneur. Voir [les règles](Les-Cloches-de-Karn/06-Jeu.md) et [les simulations](Les-Cloches-de-Karn/13-Equilibrage.md).

**Échap** ouvre le menu. **Options** donne accès au son, au plein écran, aux tailles du texte et au fondu court. **Charger → Chapitres terminés** reprend la dernière version achevée de chaque chapitre à sa première scène. Pendant un duel, **Reprendre** reprend le combat suspendu. Quitter le duel puis choisir **Continuer** ramène à la page qui le précède. L’enregistrement automatique laisse intacte la sauvegarde manuelle. À l’écran de fin, **Revenir au choix** restaure le contrat chez Ysilde, la décision de raccompagner Éléonore ou le dernier choix au clocher, selon le dénouement. Au menu principal, **Continuer** rouvre la sauvegarde automatique. Charger une autre scène demande confirmation avant de remplacer cette partie. Signer un nouveau contrat demande confirmation si cette sauvegarde existe.

Pour tester un passage directement, ouvrir [Tester_Karn.tscn](Waymark-Engine-main/Tester_Karn.tscn) et appuyer sur **F6**. Choisir la scène dans le menu en haut à droite. **F3** relance le passage et **F2** masque ou affiche le menu. Pour le jour 6, choisir « IV · La dernière sonnerie ». Pour essayer les fins, choisir « Au clocher · les cinq voies », « Au clocher · sans livre ni remède » ou « Le refus après la vision ». Les aperçus laissent les sauvegardes de la partie intactes.

## Contenu

- [Jeu et éditeur d’histoires](Waymark-Engine-main/)
- [Guide de l’éditeur](Waymark-Engine-main/STORY-EDITOR.md)
- [Aperçus du grimoire et des combats](Apercus/)

**Attention aux révélations.** Les [manuscrits](Ecriture-Karn/) et la [bible narrative et visuelle](Les-Cloches-de-Karn/README.md) dévoilent les mystères et les six fins.
