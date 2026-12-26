# Changer les images de l’histoire

## Illustrations du grimoire

Dans le [prologue](story/scenes/prologue.json), chaque scène illustrée peut préciser deux options. Toutes deux sont désactivées par défaut.

```json
{
  "illustration": "res://assets/karn/livre/route.png",
  "ink_on_paper": true,
  "flip_illustration": true
}
```

`ink_on_paper` fait apparaître le parchemin dans les marges claires du dessin. Conserver un fond ivoire autour des coups de pinceau.

`flip_illustration` retourne horizontalement toute la composition illustrée, personnage superposé compris. Sur la route, le chasseur vu de dos doit porter la sacoche à droite et le fourreau à gauche. Vérifier les inscriptions et les signes distinctifs avant d’utiliser cette option ailleurs.

### Contrat du prologue

Sur `p_pli`, `illustration` fournit le papier avec le sceau. Le grimoire imprime par-dessus les quatre paragraphes de `inscription`, séparés par une ligne vide. Le premier décrit la mission. Les trois suivants contiennent chacun un intitulé et un montant sur deux lignes. La signature `{nom}` se redimensionne dans la zone à gauche du sceau. En cas de changement de papier, vérifier ces emplacements dans [folio_insert.gd](scenes/book/layouts/folio_insert.gd).

## Exemple de duel

Le [scénario jouable](story/scenes/test_combat.json) utilise une seule scène de duel pour quatre combinaisons. Le choix du voyageur fixe son portrait. L’itinéraire fixe le décor et l’adversaire. Ces trois valeurs sont indépendantes.

## 1. Donner une valeur initiale

Dans [story/story.json](story/story.json), le champ facultatif `variables` initialise les variables à chaque nouvelle partie. Voici un exemple pour lancer directement la scène de combat fournie.

```json
{
  "title": "Les Ruines de Karn",
  "start_scene": "test_combat_duel",
  "variables": {
    "lieu": "forest",
    "heros": "ranger",
    "nom": "Kaël",
    "ennemi": "wolf",
    "adversaire": "Loup des remparts",
    "assaut": "Le loup surgit des fougères.",
    "habilete": 9,
    "endurance": 12,
    "chance": 8
  }
}
```

Le manifeste livré commence au prologue et initialise uniquement `lieu`. Les autres valeurs sont renseignées par les choix.

## 2. Modifier uniquement le décor

Un choix peut remplacer une seule variable en conservant les personnages déjà choisis. Cet exemple suppose que les deux protagonistes ont été définis plus tôt dans l’histoire.

```json
{
  "text": "Attirer la bête dans la crypte",
  "effects": [
    { "op": "set", "var": "lieu", "value": "cave" }
  ],
  "next": "test_combat_duel"
}
```

Pour un choix avec jet de dés, placer les effets dans `roll.success_effects` ou `roll.failure_effects`.

## 3. Composer la rencontre

Ces champs vont dans l’objet `combat`, à côté des statistiques et des destinations de victoire et de défaite.

```json
{
  "background": "res://assets/combat/{lieu}.png",
  "player_portrait": "res://assets/combat/{heros}.png",
  "enemy_portrait": "res://assets/combat/{ennemi}.png",
  "player_name": "{nom}",
  "enemy_name": "{adversaire}",
  "opening": "{assaut}"
}
```

| Champ | Fichiers fournis | Conseils de composition |
|---|---|---|
| `background` | `cave.png`, `forest.png` | Paysage 16:9. Garder la zone centrale calme pour les dés. |
| `player_portrait` | `ranger.png`, `huntress.png` | PNG transparent 2:3, buste à gauche, regard vers la droite. |
| `enemy_portrait` | `goblin.png`, `wolf.png` | PNG transparent 2:3, buste à droite, regard vers la gauche. |

Les images sont chargées à l’entrée dans la scène. Un champ accepte un chemin fixe, un chemin avec une variable ou une variable contenant le chemin complet. Par exemple, `"enemy_portrait": "{portrait}"` fonctionne avec `"portrait": "res://assets/combat/wolf.png"`. Le nom affiché reste indépendant du fichier.

Omettre un portrait laisse ce côté du décor visible. Si `background` est absent ou introuvable, le moteur essaie l’ancienne image `artwork`, puis le dégradé de secours. Une image introuvable produit un avertissement dans la console. L'effet visuel `damage_effect` accepte aussi les variables.

## 4. Illustrer le grimoire

Les champs suivants se placent directement dans une scène narrative.

```json
{
  "id": "gardien",
  "chapter": "Chapitre II",
  "heading": "Le gardien des bois",
  "illustration": "res://assets/combat/{lieu}.png",
  "character": "res://assets/combat/{ennemi}.png",
  "caption": "{adversaire}",
  "text": "Une clef de cuivre tinte contre son collier.",
  "next": "test_combat_duel"
}
```

La page de gauche superpose le personnage au paysage. Ces deux images sont facultatives. En leur absence, une rose des vents occupe la page. La page de droite utilise le titre du livre si `heading` est absent. Le texte et les choix disposent chacun de leur propre défilement pour les passages longs.

Pour régler la durée de rotation, ouvrir [page_flip_panel.tscn](scenes/book/page_flip_panel.tscn) dans Godot et modifier `Duration` sur le nœud racine. La valeur initiale est de 0,94 seconde. Décocher `Enabled` active les changements instantanés.

## 5. Ajouter des fichiers

Copier les nouvelles images dans `assets/`, laisser Godot les importer et respecter la casse des chemins `res://`. Pour une version Windows mise à jour, réexporter le projet en incluant toutes les ressources. Les chemins construits à partir de variables ne sont pas forcément détectés par un export limité aux dépendances de scènes.
