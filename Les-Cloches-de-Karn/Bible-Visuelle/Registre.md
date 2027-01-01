# Registre des illustrations

[Bible visuelle](README.md) · [Prologue JSON](../../Waymark-Engine-main/story/scenes/prologue.json)

Chaque ligne associe une scène à sa source effective. Pour une nouvelle scène, relever le point de vue, les variantes du parcours et la vérification à effectuer sur la page rendue.

| Scène | Image ou ressource | Raccord à contrôler |
|---|---|---|
| Menu principal | [Brumeval sous la pluie](../../Waymark-Engine-main/assets/karn/brumeval_titre.png) | En jeu, validation artistique en attente. Panorama inspiré de la vue d’arrivée. La tour carrée, les deux bannières et le clocher sans cloche visible sont sur la droite. Le [shader du titre](../../Waymark-Engine-main/scenes/story/title_rain.gdshader) anime les deux flammes légèrement inclinées vers la gauche, leur lumière et leurs reflets synchronisés dans les ornières, les deux panaches de fumée, la pluie et les rides sur les flaques. Si le cadrage change, recaler les sources sur la peinture de 1672 × 941 pixels. Le titre reste séparé. |
| Création, fiche et paliers | [Le Chasseur](../../Waymark-Engine-main/assets/karn/chasseur_duel.png) | Tenue de voyage sans cotte de mailles, devant Brumeval. |
| Profil libre et anciennes sauvegardes | [Six portraits](../../Waymark-Engine-main/assets/book/profiles.png) | Identifiants historiques conservés. |
| Écrans de fin | Illustrations du récit | Silence, panneau de Karn. Vérité, portes de Karn. Sonneur, chasseur au clocher. Gardien, relève du garçon. Mercenaire, boiserie. Brumeval pour les morts et « Cinquante couronnes ». |
| `p_route` | [Cavalier](../../Waymark-Engine-main/assets/karn/livre/route.png) | Vue arrière, capuche bordeaux, cheval bai sombre. Le grimoire affiche cette source en miroir pour placer la sacoche à droite et le fourreau à gauche. |
| `p_pli` | [Papier et cachet du contrat](../../Waymark-Engine-main/assets/karn/livre/contrat.png) · [Composition](../../Waymark-Engine-main/scenes/book/layouts/folio_insert.gd) | Proposition en jeu. Deux plis, traces de pluie, V sur cire rouge ébréchée en bas à droite. Signature du joueur à gauche, ajoutée à la lecture. À l’auberge, le pli distinct que présente Gaspard porte le même V sur un cachet intact. |
| `p_roue` | [Charrette](../../Waymark-Engine-main/assets/karn/livre/charrette.png) | Vue détaillée après examen uniquement. Le cuivre est visible. |
| `p_choix` | [Anselme](../../Waymark-Engine-main/assets/karn/livre/anselme.png) | Mains dans la boue, visage levé, avant la remise éventuelle du médaillon. |
| `p_titre` | [Brumeval](../../Waymark-Engine-main/assets/karn/livre/village.png) | Vue extérieure commune à tous les chemins. La présence d’Anselme sous la porte dépend du choix. |

## Référence validée

Le 23 décembre 2026, l’auteur a validé [l’apparence du chasseur](Personnages/Chasseur.png). La cicatrice est au-dessus de son sourcil gauche, la sacoche à sa hanche droite et le fourreau à sa gauche. Cette référence vaut aussi pour les futures illustrations de combat. Le duel de démonstration utilise encore le rôdeur.

## Planches validées · 23 décembre 2026

Ces quatre planches servent de références pour les futures illustrations. Les dix illustrations à l’encre et au lavis sont intégrées pour essai et restent à valider par l’auteur. Les références d’origine sont conservées.

| Fiche | Planche | Raccord visuel |
|---|---|---|
| [Anselme](Personnages/Anselme.md) | [Apothicaire](Personnages/Anselme.png) | Manche gauche courte, pochette à droite. Médaillon caché sous le col avant le don. |
| [Berthe](Personnages/Berthe.md) | [Aubergiste](Personnages/Berthe.png) | Torchon à droite du tablier jusqu’au moment où elle le tend. |
| [Mortemer](Personnages/Mortemer.md) | [Doyen](Personnages/Mortemer.png) | Gants fauves avant le don, manchettes visibles après. |
| [Gaspard](Personnages/Gaspard.md) | [Marchand](Personnages/Gaspard.png) | Chevalière à droite, traits tirés dès le premier soir. |

## Sanglier boiteux · vues et agencement validés le 23 décembre 2026

Les deux vues remplacent les anciennes études. Le [plan du Sanglier boiteux](Lieux/Sanglier-boiteux.md) situe les six tables, la cuisine, le passage de service derrière le bar et l’alcôve à rideaux. [Au premier soir](Lieux/Sanglier-boiteux.png), Mortemer cède sa place près du feu. [Au matin du jour 3](Lieux/Sanglier-matin.png), la chope repose sur la sacoche devant la chaise de Perrine. Ne reprendre cette disposition qu’avant le choix du joueur.

## Premier soir dans le grimoire

Illustrations intégrées et cadrage contrôlé dans Godot. Les planches de référence des personnages et de l’auberge restent inchangées. Ces trois scènes restent à valider par l’auteur.

- [Berthe au comptoir](../../Waymark-Engine-main/assets/karn/livre/berthe.png) · Elle demande l’avance. Le pichet et le torchon sont sur le bois.
- [Mortemer au feu](../../Waymark-Engine-main/assets/karn/livre/mortemer.png) · Mortemer tend la paire de sa main droite avant de plier le billet. Un seul gant est visible, avec quatre doigts et le pouce replié sur la paume. Une petite boucle ferme le poignet de cuir fauve. L’alcôve est encore libre.
- [Gaspard sous l’escalier](../../Waymark-Engine-main/assets/karn/livre/gaspard.png) · La chevalière est à sa droite. Le V se retrouve sur la cire du pli qui contient la lettre. Montrer cette image uniquement avant l’ouverture.

## Matin du jour 2

[Perrine à la fenêtre](../../Waymark-Engine-main/assets/karn/livre/perrine.png) · Lavis en jeu, à valider. Cadrage contrôlé dans le grimoire. La messagère présente sa sacoche de cuir brun à deux boucles. Aucun verre sur le rabat. Réserver la chope au souper puis au matin suivant. Voir [la fiche de Perrine](Personnages/Perrine.md).

## Décisions en attente

- [Carte de Brumeval](../../Waymark-Engine-main/assets/karn/livre/brumeval.png) · `i1_carte`. Essai panoramique du matin du jour 2. Vue en plongée proposée pour la navigation. La [fiche du marché](Lieux/Marche.md) et les vues de rue restent les références. La porte sud à deux tours rondes est une interprétation cartographique à revoir au regard de la tour carrée de la vue d’arrivée. Les noms, la rose des vents, les chemins à l’encre et les annotations sont tracés dans Godot. Sur les trois journées, le [shader](../../Waymark-Engine-main/scenes/book/layouts/atlas.gdshader) garde le trait fixe. Les reflets suivent le courant et cinq chutes, avec une interruption sous le pont. Seules les deux cheminées déjà fumantes du Sanglier émettent des volutes. La roue du moulin tourne lentement en perspective, derrière le support et le muret. Les remous à la sortie suivent les pales. Dès que la visite du moulin est enregistrée (moulin_visite = 1), la roue reste immobile et le courant continue. Le frein du lavoir commande une autre roue, hors champ. « Réduire les effets » fige la carte. Si le dessin change, recaler les panaches et les tracés du [générateur du masque](../../Waymark-Engine-main/tools/bake_brumeval_flow.gd) sur les 1 681 × 936 pixels de référence, puis régénérer brumeval_flow.png.

Les deux illustrations du marché sont proposées en jeu. Le cadrage a été vérifié dans le grimoire.

- [La place](../../Waymark-Engine-main/assets/karn/livre/marche.png) ([plan](Lieux/Marche.md)) · `i1_marche`. Aubin et Lise encadrent l’allée avant la décision sur la botte. Les accessoires du chasseur restent hors champ.
- [La couturière](../../Waymark-Engine-main/assets/karn/livre/couturiere.png) ([fiche](Personnages/Couturiere.md)) · `i1_couturiere`. Le garde s’éloigne, la convocation est encore pliée et la mère tient le papier de sa main droite.

- [Médaillon](Objets/Indices.md) · définir la gravure en gros plan avant de la montrer à Karn.

## Fiche, carnet et menus

Rendu proposé le 30 décembre 2026, en attente de validation. Sur la [fiche ouverte](../../Apercus/Carnet/1280_longue.png), les onglets de gauche reprennent le cuir et le laiton de la reliure. À droite, les [intercalaires et les plumes](../../Apercus/Carnet/1280_plumes.png) utilisent le grain du papier du grimoire. L’intercalaire actif prolonge la page. Les intitulés restent du texte du jeu.

Le [menu de pause](../../Apercus/Menus/pause_titre.png) et les actions du livre partagent le [même rendu](../../Waymark-Engine-main/scenes/book/folio_trim.gdshader). Prélever le papier sur la partie plane de la page gauche, à distance du pli central. Sur [l’écran titre](../../Apercus/Menus/continuer.png), le filet doré encadre la sélection sans masquer le village.

## Carnet de chasse

Rendu validé par l’auteur le 30 décembre 2026. Le [dessin au crayon](../../Waymark-Engine-main/scenes/combat/engraving.gdshader) utilise le décor et le portrait de l’adversaire définis dans chaque rencontre. Le cadre de droite (680 × 668 sur la composition de référence de 1280 × 720) exclut le chasseur. Les contours apparaissent avant les hachures sur le papier grainé de la page gauche, à bords irréguliers. Des coups de gomme font ressortir les yeux et les crocs. Aucun instantané de l’écran, aucun lettrage dans le dessin.

Sur le dernier coup, garder le négatif 0,20 s. Tracer le dessin de 0,45 à 2,25 s et le montrer en entier jusqu’à 3,30 s. Cadrer l’adversaire de 3,30 à 4,20 s, puis revenir au livre de 4,60 à 5,70 s. Le texte apparaît ensuite en 0,50 s. Si le chasseur meurt, le dessin s’efface avant le texte de mort et la séquence dure 8 s. En cas d’accord ou de fuite, la page arrive directement.

Contrôler la route sous la pluie, le péage, les pillards, le col, le manoir, la patrouille, le poste, la forêt, le ravin et la nef avec [le test de rendu](../../Waymark-Engine-main/tests/duel_fx_test.gd). Le [repère de garde](../../Waymark-Engine-main/assets/karn/parade.png) est une texture d’interface indépendante, exclue des portraits et des dessins au crayon.

## Jour 2 · Détours en jeu, visuels proposés

- [Route du sud](../../Waymark-Engine-main/assets/karn/sud.png) · `i1_bandits`. Le fossé et les pâtures sont à gauche, le talus à droite. Les ridelles récupérées sur la charrette encadrent la perche. La charrette embourbée et la file sont derrière le point de vue. Le mari a déjà récupéré son cheval.
- [Sanglier](../../Waymark-Engine-main/assets/karn/sanglier.png) et [route du sud sous la pluie](../../Waymark-Engine-main/assets/karn/route_pluie.png) · proposés et intégrés au prologue. Portrait détouré tourné vers la gauche, poil mouillé, ronce à l’oreille. Route forestière au crépuscule après la charrette, sans barrière ni ridelles. Aucun texte. La chute au galop montre le sanglier avant le duel. Pendant la [charge](../../Apercus/Grimoire/lecture_sanglier_charge.png), le bord droit se fond dans la brume. La cape du chasseur se fond à gauche dans la [fiche](../../Apercus/Grimoire/lecture_fiche_neutre.png) et en duel. Les portraits sources restent intacts.
- [Chasseur](../../Waymark-Engine-main/assets/karn/chasseur_duel.png) et [chef du péage](../../Waymark-Engine-main/assets/karn/peager.png) · combat et carnet de combat. Le chasseur présente sa joue droite. La cicatrice du sourcil gauche est hors champ. Le chef au bonnet jaune représente le groupe, dont l’effectif est indiqué pendant le combat.
- [Chasseur blessé](../../Waymark-Engine-main/assets/karn/chasseur_blesse.png) · variante intégrée le 31 décembre 2026, à valider visuellement. Sous un tiers des PV, coupure fraîche à la joue droite, lèvre fendue et col taché. La cicatrice ancienne reste hors champ. Le masque conserve la silhouette du portrait de duel. Le bouclier de Défense est un symbole validé par l’auteur et ne change pas l’équipement.
- Sur la carte du marché, la forge proposée ouvre à l’ouest de la place, au bout des étals rouges. Pour aller au moulin, rejoindre le chemin du cimetière jusqu’à la bifurcation, puis traverser le pont vers la roue.
- [Retour sur la place](../../Apercus/Grimoire/lecture_i2_carte.png) · `i2_carte`. Au jour 3, la même gravure reçoit les indications d’Aubin. Le lavoir est accessible par la galerie en amont du pont. Le tracé de l’atelier s’arrête devant les étals rouges. La sortie vers le gué emprunte la porte sud. Ces repères restent à valider par l’auteur.

### La ruelle de Lise, jour 3

- [La ruelle](../../Waymark-Engine-main/assets/karn/rue_lise.png) et [le pillard aux cheveux bouclés](../../Waymark-Engine-main/assets/karn/pillard.png) sont intégrés à [l’affrontement](../../Apercus/Grimoire/lecture_i2_pillards.png) de `i2_pillards`. Propositions à valider. Le portrait représente un des deux adversaires. Le chef du péage au poignet bandé ne participe jamais au vol.
- La [fiche du marché](Lieux/Marche.md) situe la rencontre. Le perron apparaît avant le premier accès à la carte du jour 3. La scène ne constitue pas un trajet permanent.

### Le sentier des bergers, jour 4

- [Le col](../../Waymark-Engine-main/assets/karn/col.png) et [le loup](../../Waymark-Engine-main/assets/karn/loup.png) sont proposés et intégrés à [la rencontre](../../Apercus/Grimoire/lecture_i2_meute.png). Le portrait représente l’un des deux loups. Aucun collier. Les bergers et leurs chiens restent à l’enclos en contrebas jusqu’à une éventuelle intervention.
- [La carte du jour 4](../../Apercus/Grimoire/lecture_i2_carte_quatre.png) mène à l’étal jaune, à la sortie sud vers le gué et au parvis vers les Veyr. Le trajet du manoir s’arrête au dernier repère établi, avant la rue des jardins. Le bâtiment reste hors cadre.

### Du manoir à la porte sud, jour 4

Propositions intégrées en combat, à valider par l’auteur.

- [Le garde des Veyr](../../Waymark-Engine-main/assets/karn/garde_veyr.png) dans [les archives](../../Waymark-Engine-main/assets/karn/archives_veyr.png) · [i2_garde_veyr](../../Apercus/Grimoire/lecture_i2_garde_veyr.png). Bonnet rouille, barbe grise, livrée verte bordée de galon doré. Les cahiers ont été ramassés. La table reste à l’écart de l’allée. La fenêtre et la porte ouverte donnent sur la cour des porteurs. Les caisses laissent le passage libre.
- [Le plus grand des deux hommes](../../Waymark-Engine-main/assets/karn/patrouilleur.png) de Mortemer à [la porte sud](../../Waymark-Engine-main/assets/karn/porte_sud.png) · [i2_patrouille](../../Apercus/Grimoire/lecture_i2_patrouille.png). Cheveux noirs courts, moustache fine, cape bleue et fermoir en métal blanc. L’effectif est indiqué au-dessus des actions. Vue depuis la route en direction du village, herse levée, muret où les deux hommes peuvent s’asseoir. Le gué est derrière le spectateur.

## Jour 5 · La tête mise à prix

Propositions intégrées, en attente de validation artistique. [La chasseuse](../../Waymark-Engine-main/assets/karn/chasseuse.png) est détourée sur fond transparent, tournée vers la gauche de l’image, tresse relevée, cicatrice sur la joue gauche et écharpe bleue. Dans [le ravin](../../Waymark-Engine-main/assets/karn/ravin.png), le lacet sur la gauche rejoint le pin hors cadre. Le blessé et son compagnon restent à l’écart du duel. [Aperçu en combat](../../Apercus/Grimoire/lecture_i3_chasseuse.png).

## Jour 5 · La garde de Brumeval

Trois propositions intégrées au combat, en attente de validation artistique. Le [jeune garde](../../Waymark-Engine-main/assets/karn/garde_poste.png) représente les deux hommes de la patrouille. Marrek reste en retrait.

- [Au poste](../../Waymark-Engine-main/assets/karn/poste_route.png), les deux bols restent près des marches. La cour donne accès aux écuries. [Aperçu en combat](../../Apercus/Grimoire/lecture_i3_garde_route.png).
- [À la lisière](../../Waymark-Engine-main/assets/karn/poste_foret.png), les sapins masquent la manœuvre du second garde. [Aperçu en combat](../../Apercus/Grimoire/lecture_i3_garde_foret.png).

## Jour 3 · Deux planches proposées en jeu le 27 décembre 2026

- [Ysilde et les fiches](../../Waymark-Engine-main/assets/karn/livre/ysilde.png) · [i2_lit](../../Apercus/Grimoire/lecture_i2_lit.png). Profil gauche, nez légèrement busqué, tempes argentées, longue tresse brune, robe bleu ardoise et tablier de toile. Le coude reste visible. Une partie du mur au pied du lit suffit. Ysilde retient une fiche pendant que le chasseur rattrape celle d’Anselme hors champ. Quatorze fiches récentes au total. Perrine n’a pas encore la sienne. L’ancien papier et la sacoche restent hors cadre.
- [Aubin au gué](../../Waymark-Engine-main/assets/karn/livre/aubin_crue.png) · [i2_crue](../../Apercus/Grimoire/lecture_i2_crue.png). Reprendre le cordonnier assis à gauche du [marché](../../Waymark-Engine-main/assets/karn/livre/marche.png). Le courant l’a poussé côté cabane. La lanterne du frêne éclaire les deux souliers. Colin est au contact, hors cadre. Le choix du secours et la déchirure de la manche viennent plus tard.

## Planches complémentaires en jeu · en attente de validation

Les deux planches du gué et du mur des noms restent les références de travail pour Aubin et Ysilde. Les aperçus ci-dessous montrent les cadrages dans le grimoire. Les choix du lecteur déterminent les images rencontrées.

| Scène et aperçu | Lavis | Raccord |
|---|---|---|
| [i1_forge](../../Apercus/Grimoire/lecture_i1_forge.png) | [L’apprentie](../../Waymark-Engine-main/assets/karn/livre/enclume.png) | Suie loin des yeux. Les clients et la quantité de fer restent hors champ. |
| [i1_etriers](../../Apercus/Grimoire/lecture_i1_etriers.png) | [Les deux étriers](../../Waymark-Engine-main/assets/karn/livre/clocher.png) | Uniquement si le chasseur monte. L’escalier débouche sous la poutre. |
| [i1_lest](../../Apercus/Grimoire/lecture_i1_lest.png) | [Les pierres](../../Waymark-Engine-main/assets/karn/livre/pierres.png) | Évocation des deux rangées calées dans la paille d’après Tobin. Le chasseur ne fait pas ouvrir une tombe. |
| [i2_matin_trois](../../Apercus/Grimoire/lecture_i2_matin_trois.png) | [La chaise de Perrine](../../Waymark-Engine-main/assets/karn/livre/chope.png) | À la transition des deux chapitres, avant le retrait de la chope. Reprendre [le couvert du matin](Lieux/Sanglier-matin.png) et [la sacoche](Personnages/Perrine.md). |
| [i2_gue](../../Apercus/Grimoire/lecture_i2_gue.png) | [Au-delà du gué](../../Waymark-Engine-main/assets/karn/livre/lisiere.png) | Le chemin monte à la lisière. Ysilde vide sa marmite. La sacoche éventuelle reste hors champ. |
| [i2_clou](../../Apercus/Grimoire/lecture_i2_clou.png) | [Les deux oreillers](../../Waymark-Engine-main/assets/karn/livre/hugues.png) | Uniquement après la lecture de l’acte. À l’étage, la fenêtre donne sur la cime des arbres. |
| [i2_aubin](../../Apercus/Grimoire/lecture_i2_aubin.png) | [Le talon](../../Waymark-Engine-main/assets/karn/livre/cordonnier.png) | Aubin examine une des trois bottes. Les deux trous sont visibles avant la discussion sur les loups. |
| [i2_lavoir](../../Apercus/Grimoire/lecture_i2_lavoir.png) | [La voix du lavoir](../../Waymark-Engine-main/assets/karn/livre/lavoir.png) | Tobin agenouillé, corde par-dessus la grille, conduit noir. La femme et le panier restent invisibles. Tourner la page après « mais elle est coincée ». |
| [i2_releve_poste](../../Apercus/Grimoire/lecture_i2_releve_poste.png) | [La relève](../../Waymark-Engine-main/assets/karn/livre/releve_couturiere.png) | Seule devant les marches du poste, la couturière lève la main droite. La malle de Lise apparaît après le changement de page. |
| [i2_perron](../../Apercus/Grimoire/lecture_i2_perron.png) | [La malle de Lise](../../Waymark-Engine-main/assets/karn/livre/malle.png) | Le porteur de dos a relevé sa capuche brune. Seul l’homme côté porte est bouclé. Le chef du péage et Lise restent absents. |
| [i2_chemise_bleue](../../Apercus/Grimoire/lecture_i2_chemise_bleue.png) | [La chemise bleue](../../Waymark-Engine-main/assets/karn/livre/cellule.png) | Le garçon de dix-neuf ans se lève et renverse son bol. Montrer son visage seulement après ouverture de la porte. La réponse sur les gardes termine cette double page. |
| [i2_grilles](../../Apercus/Grimoire/lecture_i2_grilles.png) | [Les archives à vendre](../../Waymark-Engine-main/assets/karn/livre/grilles.png) | Caisses sans texte dans le dessin. La mention « à vendre » figure dans le récit, sur un côté hors champ. Aucun blason inventé. |
| [i2_boite](../../Apercus/Grimoire/lecture_i2_boite.png) | [La chanson](../../Waymark-Engine-main/assets/karn/livre/boite.png) | [Gaspard](Personnages/Gaspard.md) porte sa chevalière à droite. Uniquement si le chasseur prend le temps de l’écouter. |
| [i2_doyen](../../Apercus/Grimoire/lecture_i2_doyen.png) | [Les mêmes égards](../../Waymark-Engine-main/assets/karn/livre/marchandage.png) | [Mortemer](Personnages/Mortemer.md) plie son billet d’une seule main. Pas de chevalière. |
| [i2_recette](../../Apercus/Grimoire/lecture_i2_recette.png) | [La recette](../../Waymark-Engine-main/assets/karn/livre/remede.png) | Après la discussion sur l’épidémie. Ysilde a les yeux sombres, baissés vers le livre. Elle reconnaît la recette avant le choix de prendre ou de laisser la fiole. Le registre est requis. |

## Jour 5 · Karn

Les cinq dessins intégrés le 28 décembre ont été retenus le 29 décembre 2026 après contrôle dans le grimoire.

| Scène | Dessin | Raccord à contrôler |
|---|---|---|
| [i3_pain](../../Apercus/Grimoire/lecture_i3_pain.png) | [La rue du pain](../../Waymark-Engine-main/assets/karn/livre/karn_pain.png) | Après [le dernier clou](../../Apercus/Grimoire/lecture_i3_rue.png), la rue apparaît en pleine page sans clocher au fond. L’enfant s’éloigne en sabots. L’étal est à droite. L’homme à l’escabeau et l’ordonnance sont hors cadre. |
| [i3_paves](../../Apercus/Grimoire/lecture_i3_paves.png) | [La rue en ruine](../../Waymark-Engine-main/assets/karn/livre/karn_ruines.png) | Conserver le même cadre que sur la page précédente, avec les trois marches et l’arche à gauche, le sommet au fond et le toit effondré à droite. Toits du fond crevés, sans clocher. La main et la pièce restent hors champ dans les deux parcours. Les signatures apparaissent dans le carnet à la [page suivante](../../Apercus/Grimoire/lecture_i3_ordonnance.png). |
| [i3_etal](../../Apercus/Grimoire/lecture_i3_etal.png) | [Les pommes rouges](../../Waymark-Engine-main/assets/karn/livre/mathilde_etal.png) | Seulement si le joueur s’arrête. Cheveux blonds coupés au menton, robe bleu ardoise et châle clair rayé de rouge. Une main droite d’enfant, à l’échelle du visage, vient de lâcher le caillou. Conserver la manche ample et les doigts lisses. La pierre réservée reste à part sur sa toile. Les pieds sont hors cadre. |
| [i3_sept](../../Apercus/Grimoire/lecture_i3_sept.png) | [Éléonore à la lampe](../../Waymark-Engine-main/assets/karn/livre/eleonore.png) | Après [le bruit du briquet](../../Apercus/Grimoire/lecture_i3_escalier.png). Les sept noms sont évoqués [après la pose de la lampe](../../Apercus/Grimoire/lecture_i3_chaise.png). Pour le clocher, joindre l’[étude mère et fille](Personnages/Eleonore-Constance.png), validée par l’auteur le 28 décembre 2026. |
| [i3_dix_huit](../../Apercus/Grimoire/lecture_i3_dix_huit.png) | [La rue à la première cloche](../../Waymark-Engine-main/assets/karn/livre/karn_sonnerie.png) | Vue de l’étage. Germain en chemise rapiécée a posé le seau. À gauche, la femme au balai. À droite, le pied nu devant les marches. Au fond, Perrine attend. Elle frappe [à la page suivante](../../Apercus/Grimoire/lecture_i3_reprise.png). On ne distingue ni la surface de l’étal ni ce que porte Perrine. |

## Jour 6 · Le Sonneur et Constance

- [Le maillon](../../Waymark-Engine-main/assets/karn/livre/maillon.png) · `i4_choix` · intégré, à valider par l’auteur. Constance fait glisser un maillon entre ses doigts. Deux bracelets reliés au mur par de fines chaînes, marque rouge au poignet et grain de beauté sous l’œil gauche. Aucun dénouement anticipé. Le portrait reste à gauche pendant la [lecture](../../Apercus/Grimoire/lecture_i4_maillon.png) et face aux [décisions](../../Apercus/Grimoire/lecture_i4_decision.png).

[Entrée animée du Sonneur](../../Waymark-Engine-main/scenes/combat/bell_prelude.gd) validée par l’auteur le 30 décembre 2026 pour `i4_duel`. Dans la nef noire, quatre coups de cloche éclairent un poing, deux mains, le voile puis la silhouette entière. Conserver les quatre bras et le visage sous le voile. Ni cloche ni corde à l’image. Le haut de la tour reste hors champ pour réserver la découverte des cloches disparues au sommet. Les flammes consument la silhouette et révèlent le duel. Le dernier écho efface le nom du chasseur lettre par lettre avant son retour. Garder le même calcul de feu dans `bell_prelude.gdshader` et `vignette.gdshader` pour éviter un double contour.

La [planche des deux visages](Personnages/Eleonore-Constance.png) est validée. Les illustrations du Sonneur et de Constance, la silhouette de combat et la nef sont retenues pour le jeu le 29 décembre 2026. Les deux lavis occupent 562 unités dans le grimoire.

| Scène | Ressource | Raccord |
|---|---|---|
| [Les mains](../../Apercus/Grimoire/lecture_i4_appel.png) | [Le Sonneur](../../Waymark-Engine-main/assets/karn/livre/sonneur.png) | Après la découverte des quatre bras. Le visage reste sous le voile. Le geste se fait à vide. Le haut de la tour est hors champ. |
| [Le duel](../../Apercus/Grimoire/lecture_i4_duel.png) | [Nef](../../Waymark-Engine-main/assets/karn/nef.png) et [silhouette détourée](../../Waymark-Engine-main/assets/karn/sonneur.png) | Les mêmes mains, coutures et marches. Éléonore reste derrière le pilier. Ni corde visible ni cloche. |
| [La fenêtre](../../Apercus/Grimoire/lecture_i4_constance.png) | [Constance](../../Waymark-Engine-main/assets/karn/livre/constance.png) | Après la découverte de la charpente vide. Robe bleu grisé. Grain de beauté sur sa joue gauche. La mèche reste cachée dans le col. Constance porte un bracelet d’argent à chaque poignet. Une chaîne fine relie chaque bracelet au mur. La boîte et le garçon n’interviennent que plus tard. |

[Le carnet](../../Apercus/Grimoire/lecture_i4_carnet.png) reprend le billet du Sanglier en entier à droite. Garder la même écriture et les mêmes mots dans les deux scènes.

## L’église et le manoir

L’auteur a validé ces deux dessins le 29 décembre 2026.

- [Aldren](Personnages/Aldren.md) · [i1_aldren](../../Apercus/Grimoire/lecture_i1_aldren.png). Le livre de Jeanne Roussel est à bout de bras. Le registre est sur la table. Le carnet attend la réponse sur la cloche à la page suivante.
- [Les vingt-sept lettres](../../Waymark-Engine-main/assets/karn/livre/lettres_constance.png) · [i2_lettres](../../Apercus/Grimoire/lecture_i2_lettres.png). Après l’ouverture du tiroir inférieur. Les plis se chevauchent, sans cachets ni adresses visibles. Le bois sous la serrure du tiroir supérieur a éclaté.

## Les fins

L’auteur a validé les six dessins des fins et la boiserie du Mercenaire le 29 décembre 2026. Chaque dessin occupe 562 unités dans le grimoire. Chaque lien de la première colonne ouvre une capture de la page jouable.

| Fin et page | Illustration | Raccord |
|---|---|---|
| [Le treuil · i4_chaine, i4_maillon, i4_barre](../../Apercus/Grimoire/treuil.png) | [Tambour et chaîne](../../Waymark-Engine-main/assets/karn/livre/treuil.png) | Nouvelle version intégrée, à valider par l’auteur. Gros plan du treuil à droite des battants fermés, depuis la cour. La chaîne sort du cadre en bas. Le tambour et les maillons peints bougent à chaque traction. La barre, le parvis et les soldats restent hors champ. |
| [Le poids de la vérité · i4_portes](../../Apercus/Grimoire/lecture_i4_portes.png) | [Les portes de Karn](../../Waymark-Engine-main/assets/karn/livre/portes_karn.png) | Après « Vous poussez. », depuis la cour. La barre soulevée et le treuil restent hors cadre. Les hommes de Mortemer reculent sur le parvis, la lance est à terre. Le chasseur tient encore la fiole en réserve. Les soldats entrent après la remise du remède. |
| [Le dernier sonneur · i4_marche](../../Apercus/Grimoire/lecture_i4_marche.png) | [Le chasseur au clocher](../../Waymark-Engine-main/assets/karn/livre/chasseur_clocher.png) | Après le transfert, pendant qu’Éléonore raccompagne Constance. Même poutre et mêmes attaches murales que sur le [portrait de Constance](../../Waymark-Engine-main/assets/karn/livre/constance.png). Cicatrice au-dessus du sourcil gauche du [chasseur](Personnages/Chasseur.md), deux chaînes d’argent aux poignets. Ceinturon et épée déposés, sac confié à Éléonore. Le carnet reste dans sa poche. Garder ce dessin hors de la relève du garçon. |
| [Le Silence de Brumeval · i4_panneau](../../Apercus/Grimoire/lecture_i4_panneau.png) | [Les quatre lettres](../../Waymark-Engine-main/assets/karn/livre/panneau_karn.png) | Plusieurs mois après les cris sur la place. Le voyageur regarde depuis la [route du sud](Lieux/Vallee.md). Reprendre la porte fortifiée et la pente du [village du prologue](../../Waymark-Engine-main/assets/karn/livre/village.png), cette fois sans feux. Le givre marque le temps écoulé. BRUMEVAL est centré sur l’ancienne planche et barré d’un trait. KARN est gravé sur une chute de bois plus claire ajoutée au-dessous avec deux clous. |
| [Le gardien du pacte · i4_poignets](../../Apercus/Grimoire/lecture_i4_poignets.png) | [La relève](../../Waymark-Engine-main/assets/karn/livre/releve_garcon.png) | Le [garçon](../../Waymark-Engine-main/assets/karn/livre/cellule.png) a remonté les manches de sa chemise bleue. Col ouvert, poignets nus. Seule Constance porte encore les chaînes. Cette vue suit la promesse et précède le transfert. |
| [Les trois retours · i4_tresse](../../Apercus/Grimoire/lecture_i4_tresse.png) | [La tresse jaune](../../Waymark-Engine-main/assets/karn/livre/tresse_colin.png) | Au poste, après la civière. Colin a les pieds nus. Sa fille renoue le brin de laine. L’autre main reste hors champ pour préserver les deux issues du gué. |
| [Le poids de la vérité · i4_pierre](../../Apercus/Grimoire/lecture_i4_pierre.png) | [Le jardin](../../Waymark-Engine-main/assets/karn/livre/constance_jardin.png) | Constance a retrouvé ses 54 ans. Même grain de beauté sous son œil gauche. La pierre est contre le mur près du puits, son inscription se lit dans le récit. Éléonore reste hors champ avec ou sans berceuse. |
| [Le mercenaire · jour 5](../../Apercus/Grimoire/lecture_i3_boiserie.png) et [jour 6](../../Apercus/Grimoire/lecture_boiserie_lise.png) | [La boiserie](../../Waymark-Engine-main/assets/karn/livre/boiserie.png) | Une seule planche pour les deux variantes de `i3_boiserie`. Le couteau usé touche le bois. Le nom de Lise n’apparaît que dans le récit après réception de la lettre de sa sœur. |
