# Les mensonges des vivants · Le refuge

[Le matin du jour 3](../01-Le-village-qui-ne-dort-plus/06-La-seconde-nuit.md) · [Scènes jouables](../../Waymark-Engine-main/story/scenes/refuge.json) · [Découpage](../../Les-Cloches-de-Karn/14-Decoupage.md)

Les scènes II.01 à II.03 prolongent le petit déjeuner. Les passages en italique indiquent les conditions. La décision sur le contrat reste à écrire en II.04.

## Le rond de bière

« Les yeux bruns, dites-vous. Des taches de rousseur. Elle porte sa tresse sur l’épaule droite. »

Berthe ferme les yeux.

« Et quand elle sourit, ça remonte plus d’un côté que de l’autre », ajoutez-vous.

« Lequel ? »

Vous essayez de l’imiter.

« Non, dit Berthe. Là, on dirait que vous avez mal aux dents. »

Elle attend encore un peu, les yeux fermés.

« Ça revient ? »

Berthe secoue la tête.

« Sur l’ardoise, j’ai marqué de la réveiller au premier chant du coq. Son lit est vide. J’ai trouvé ça sur le palier. »

Elle ramène la sacoche devant elle. Un coin de papier dépasse sous le rabat.

- Examiner le courrier avec Berthe. → La tournée
- Emporter la sacoche pour la rendre à Perrine. → Les pierres du gué
- Confier la sacoche à Berthe. → Les pierres du gué

## La tournée

« On peut regarder ? » demandez-vous.

« Les adresses, oui. »

Vous ouvrez la sacoche. Trois plis cachetés, tous pour des fermes. Le coin qui dépasse appartient à une feuille volante.

En haut, Perrine a écrit « Tournée du matin ». Vous lisez les noms des fermes à voix haute. Berthe vous arrête au deuxième.

« Chez les Roux, faut passer par derrière. Le chien. »

Vous retournez la feuille.

« Quoi ? » demande Berthe.

« C’est écrit au dos. Mot pour mot. »

Vous lui montrez la ligne sous votre pouce.

Chez les Roux, faut passer par derrière. Le chien.

Berthe remet la feuille avec les lettres.

« C’est moi qui lui ai dit de l’écrire. »

- Emporter la sacoche pour la rendre à Perrine. → Les pierres du gué
- Confier la sacoche à Berthe. → Les pierres du gué

## Les pierres du gué

*sacoche_perrine = 1*

« Je vais chez Ysilde. Perrine y est passée hier. Si je la retrouve, je lui rends ça. »

Berthe vous passe la sacoche.

« Et si elle revient ici ? »

« Dites-lui où je suis. »

*sacoche_perrine = 0*

« Si Perrine revient, dites-lui que je suis chez Ysilde. »

Berthe range la sacoche sous le comptoir. Vous la voyez déplacer le seau qui recueille les gouttes du tonneau.

Au gué, l’eau passe par-dessus deux des pierres plates. Vous traversez en prenant appui sur une branche ramassée au bord du chemin.

*botte_recousue = 1*

De l’autre côté, vous remuez les orteils. Au sec. Aubin avait raison, le cuir était bon.

*botte_recousue = 0*

À chaque pas, votre botte gauche fait un petit bruit de succion. Vous auriez dû laisser Aubin la recoudre.

À la lisière, une femme vide une marmite devant sa porte.

« Ysilde ? »

*sacoche_perrine = 1*

Son regard s’arrête sur la sacoche à votre épaule, puis passe derrière vous. Personne.

« Si c’est pour remplir la marmite, vous arrivez juste à temps. »

- Donner un coup de main à Ysilde. → Le mortier

## Le mortier

Vous remplissez la marmite au tonneau et la portez jusqu’au foyer. La femme vous indique du pied un crochet pour la suspendre.

« Je m’appelle {nom}. Je loge chez Berthe. »

« Alors vous savez déjà que je suis sorcière. »

*question_courrier = 0*

« On m’a dit que vous aviez recousu la main d’un homme sur la table de sa cuisine. »

« Oui. Sa femme avait peur que je tache la nappe de la salle à manger. »

*question_courrier = 1*

« On m’a dit que vous étiez herboriste. »

« C’est ce que je mets sur mes factures. »

Ysilde reprend son pilon.

« Il commence à se passer des choses étranges », dites-vous.

« Vous allez devoir être plus précis. On habite à côté d’une ville morte dont les cloches sonnent toutes les nuits. »

« J’oublie des choses. »

Le pilon s’arrête.

« Depuis quand ? »

- « J’imagine que la question est censée être amusante. » → Le souvenir manquant
- « Depuis cette nuit. » → Le souvenir manquant

## Le souvenir manquant

*ironie_ysilde = 1*

« Elle est sérieuse, dit Ysilde. Hier matin, vous aviez déjà des trous de mémoire ? »

« Non. Le premier, c’était cette nuit. »

*ironie_ysilde = 0*

« Cette nuit, répète Ysilde. Vous avez dormi combien de fois chez Berthe ? »

« Deux. »

« Qu’est-ce qui vous manque ? »

« Une conversation avec Perrine. Je me rappelle qu’elle m’a expliqué le chemin pour venir ici. Elle m’a même fait promettre de ne jamais poser ma chope sur sa sacoche. »

« Elle a bien fait. »

« Ce que je voudrais savoir, c’est pourquoi j’ai écrit dans mon carnet qu’il fallait que je dorme chez vous. J’ai même précisé que c’était Perrine qui me l’avait dit. »

Ysilde vous tend la main.

« Je peux voir ? »

- Lui montrer la page du carnet. → La deuxième nuit
- Garder le carnet et raconter le réveil. → La deuxième nuit

## La deuxième nuit

*carnet_montre = 1*

Ysilde lit les trois lignes. Elle garde le doigt sur le nom de Perrine.

« C’est bien votre écriture ? »

« Oui. J’aimerais bien pouvoir vous dire le contraire. »

*carnet_montre = 0*

« Il y a des noms là-dedans que je préfère garder pour moi. »

Ysilde retire sa main.

Vous lui racontez les cloches, la bougie rallumée, puis les trois lignes sur la table de nuit. Vous les lui récitez de mémoire.

« Pourquoi cette nuit ? demandez-vous. J’étais déjà chez Berthe la veille. »

« Et hier soir, quand vous êtes entré, il a fallu vous présenter ? »

Berthe vous avait même gardé un tabouret.

« Vous avez mangé à leur table, dit Ysilde. Vous avez dormi sous leur toit. Vous avez écouté leurs malheurs. Ils commencent à vous compter parmi les leurs. »

- « Comment je fais pour que ça s’arrête ? » → À deux jours de marche
- « Je voulais surtout toucher mes cent cinquante couronnes. » → À deux jours de marche

## À deux jours de marche

*solde_ysilde = 1*

« Les cloches ne font pas la différence, dit Ysilde. Passez la nuit de ce côté du gué. Ce que vous avez perdu, vous ne le retrouverez pas en dormant ici. Mais demain matin, vous saurez encore à quoi ressemble Perrine. »

*solde_ysilde = 0*

« Passez la nuit de ce côté du gué, dit Ysilde. Ce que vous avez perdu, vous ne le retrouverez pas en dormant ici. Mais demain matin, vous saurez encore à quoi ressemble Perrine. »

« Il suffit de partir ? »

« Pour garder ses souvenirs, oui. À condition d’être assez loin quand ça sonne. »

Vous lui parlez de l’homme à la charrette. De la grange à deux jours de marche. De sa femme qui entendait les cloches alors que lui n’entendait rien.

« Il avait même gardé ses souliers à elle », dites-vous.

« Et il se souvient d’elle. »

« Ça ne l’a pas empêchée de disparaître. »

« Voilà. »

Ysilde retire la marmite du feu.

« D’ici, on peut encore vous appeler. Moi aussi. »

- « Et Berthe, si elle vient dormir ici ? » → Une nuit de répit
- « Vous auriez un lit de libre ? » → L’invitation

## Une nuit de répit

« Si Berthe vient ici ce soir, dit Ysilde, elle gardera ce qu’il lui reste de Perrine. Si elle retourne dormir au village demain, elle en perdra encore. »

« Et son visage ? »

« Essayez de lui décrire quelqu’un qu’elle n’a jamais vu. Vous pourrez lui dire la couleur de ses yeux, la forme de son nez. Est-ce qu’elle le reconnaîtra dans la rue ? »

Vous revoyez Berthe, les yeux fermés, qui attendait que ça revienne.

« Je lui ai même fait le sourire. »

« Et alors ? »

« Elle a cru que j’avais mal aux dents. »

- « Vous auriez une place pour moi ce soir ? » → L’invitation

## L’invitation

« Vous dormirez ici ce soir », décide Ysilde.

« C’est une invitation ? »

« C’est une mesure de précaution. Les invitations, je les réserve aux gens que j’apprécie. »

Elle vous fait tirer une paillasse de dessous son lit. Vous la redressez contre le mur. Une douzaine de petits papiers se soulèvent dans le courant d’air.

« Pas là ! »

Vous rattrapez de justesse une feuille qui se détache. Vous connaissez le nom écrit en haut.

Anselme. Apothicaire.

« Vous l’avez vu ? » demande Ysilde.

- Lui raconter la rencontre sur la route. → Quatorze fiches

## Quatorze fiches

*anselme = aide*

Vous sortez le médaillon de votre poche. Ysilde passe le pouce sur l’aile usée de l’oiseau.

« Il vous l’a donné ? »

« Je l’ai aidé à se relever. »

*anselme = escorte*

« Je l’ai raccompagné jusqu’à sa porte. J’ai même entendu la clé tourner. »

Vous lui montrez le médaillon qu’il vous a donné.

*anselme = question*

« Il a cru que quelqu’un l’appelait. J’étais juste à côté et je n’ai entendu que les cloches. »

*anselme = passe*

« Sur la route, avant d’arriver au village. Il a levé la main. Je ne me suis pas arrêté. »

Ysilde reprend la feuille et la fixe au mur.

Vous comptez quatorze fiches sur le même papier. Un vieux parchemin jauni est épinglé à l’écart.

« Vous les soigniez tous ? »

« J’en ai soigné quelques-uns. Les autres, je les ai connus en demandant à ceux qui les cherchaient de me parler d’eux. »

Ysilde regarde la place libre à côté d’Anselme.

« Et ce matin, vous l’avez vue, Perrine ? »

- Lui parler du couvert de Perrine. → Le couvert de Perrine

## Le couvert de Perrine

*sacoche_perrine = 1*

Vous posez la sacoche sur la table.

« Non. Ce matin, il y avait deux bols sur la table. Le mien et celui de Perrine. Berthe savait où Perrine s’assoit, de quel côté elle pose sa sacoche. Mais son visage, plus moyen. Elle a trouvé ça sur le palier. Le lit de Perrine était vide. »

*sacoche_perrine = 0*

« Non. Ce matin, il y avait deux bols sur la table. Le mien et celui de Perrine. Berthe savait où Perrine s’assoit, de quel côté elle pose sa sacoche. Mais son visage, plus moyen. Le lit de Perrine était vide. J’ai laissé sa sacoche à Berthe. C’est elle qui l’a trouvée sur le palier. »

*courrier_examine = 1*

Vous lui parlez des trois plis cachetés et de la feuille où Perrine avait noté sa tournée du matin.

Ysilde soulève son mortier et tire un carré de papier de dessous.

« Vous voulez bien inscrire son nom ? »

« Vous avez peur de l’oublier ? »

« Moi, non. Vous, je ne sais pas encore. »

Elle vous tend la plume.

- Écrire le nom de Perrine. → La troisième fois
- Dicter la fiche à Ysilde. → La troisième fois

## La troisième fois

*main_perrine = 1*

Vous écrivez « Perrine » en haut de la feuille. Vous laissez un peu de place avant d’ajouter « Porte les lettres des fermes ».

« Qu’est-ce que vous avez laissé en blanc ? » demande Ysilde.

« Son âge. »

*main_perrine = 0*

« Perrine, dites-vous. Elle porte les lettres des fermes. »

Ysilde écrit sous votre dictée.

« Quel âge elle a ? »

« Je ne sais pas. Et vous ? »

Ysilde réfléchit.

« Ça fait des années qu’elle vient ici. Je ne le lui ai jamais demandé. »

Ysilde ajoute une ligne.

Frappe trois fois à ma porte. La troisième avec le pied.

« Pourquoi avec le pied ? »

« Les deux premières, elle frappait comme tout le monde. La troisième, c’était pour me faire croire qu’elle allait défoncer la porte. »

Elle attend que l’encre sèche. Puis elle ajoute trois mots en dessous.

Me manque déjà.

Elle fixe la fiche à côté de celle d’Anselme.

- Lire les autres fiches. → Les noms qui manquent

## Les noms qui manquent

Hugues. Meunier. Boitait de la jambe gauche. Chantait particulièrement mal.

Mathilde. Sept ans. Aimait les pommes rouges.

Germain. Charpentier. Avait promis de réparer le toit avant l’hiver.

Vous lisez les quinze fiches. Puis vous recommencez.

« Vous cherchez quelqu’un ? » demande Ysilde.

« Éléonore Veyr. Son père me paie pour la retrouver. Et le fils de la couturière. »

« Vous ne les trouverez pas sur ce mur. »

« Pourtant sa mère vous a vue hier. »

« Elle m’a parlé de lui pendant une heure. Elle se rappelait jusqu’au prix du fil qu’elle avait pris pour sa chemise. »

Ysilde tire une chaise.

« Et Gaspard, il se rappelle sa fille ? »

- Raconter à Ysilde ce que Gaspard vous a dit. → La lettre d’Éléonore

## La lettre d’Éléonore

« Gaspard m’a dit qu’elle lui avait demandé s’il rentrait dîner. »

« Et il est rentré ? »

« Oui. Il a mangé seul. »

« Et il s’en souvenait encore trois jours après, dit Ysilde. Si les cloches l’avaient prise, il aurait peut-être mis deux assiettes. Mais il aurait oublié la question. »

Ysilde vous tend une lettre.

« À sa première visite, Éléonore m’a apporté une copie de ce qu’elle avait écrit le matin de la troisième disparition. »

« Vous savez où elle est ? »

« Lisez d’abord. »

Vous reconnaissez l’écriture serrée du signet.

Trois personnes.

Je pensais avoir sauvé une vie.

Je ne sais plus combien je viens d’en condamner.

« Et les trois personnes ? »

Ysilde regarde le mur.

« Les trois premières fiches. »

- « Qui est-ce qu’elle croyait avoir sauvé ? » → La charge honorifique
- Parler à Ysilde de la convocation. → La charge honorifique

## La charge honorifique

*question_vie = 1*

« Un garçon de dix-neuf ans à qui le conseil voulait confier une charge. »

Vous reposez la lettre.

« Le fils de la couturière ? »

Ysilde hoche la tête.

*question_vie = 0*

« Le fils de la couturière devait recevoir une charge honorifique. J’ai vu la convocation. »

« Alors vous savez de qui parle Éléonore », dit Ysilde.

Vous relisez la deuxième ligne.

« C’est lui qu’elle voulait sauver ? »

« Oui. »

*date_convocation = 1*

Vous retrouvez la date dans votre carnet. Le soir du rendez-vous, les cloches ont recommencé à sonner.

*date_convocation = 0*

Vous n’avez pas recopié la date. Mais vous vous souvenez de ce que la couturière vous a dit. Les cloches ont recommencé à sonner le soir du rendez-vous.

« Vous avez parlé au prêtre ? » demande Ysilde.

« Oui. Il m’a renvoyé au conseil. »

Vous repensez à la cuillère qui dépassait de la poche d’Aldren. Aux assiettes que vous avez entendues derrière la porte de la sacristie.

« Il mange seul, d’habitude ? »

- Terminer l’extrait. → Fin de l’extrait
