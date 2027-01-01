# La dernière sonnerie · Les trois gestes

[Scènes jouables](../../Waymark-Engine-main/story/scenes/fins.json) · [Découpage](../../Les-Cloches-de-Karn/14-Decoupage.md#iv--la-dernière-sonnerie) · [Promesses et fins](../../Les-Cloches-de-Karn/15-Promesses-et-fins.md)

## Le dernier instant

Vous prenez la fiole. Éléonore pose les deux mains sur la couverture du registre.

« Dès que quelqu’un vous répond, dites-vous, je descends ouvrir les portes. »

« Et si vous n’y arrivez pas ? »

*choix_garcon = voyage*

Le garçon regarde les poignets de Constance.

« Alors ni vous ni moi on pourra la relever. »

*choix_garcon ≠ voyage*

« Le treuil marche. Je l’ai essayé. »

« Je parlais des hommes qui nous attendent derrière. »

Au bout de la poutre, Constance essaie toujours de faire taire ses chaînes.

Éléonore glisse un doigt entre les pages.

« Vous croyez qu’ils nous entendent ? »

- Parler aux morts de Karn. → La première voix · *Dès la première réponse, la relève sera impossible. · fin_karn = verite, registre_remis = 1, registre = 0*
- Attendre encore. → [Le maillon](03-Ce-qui-manque.md#le-maillon)

## La première voix

Vous vous approchez de la fenêtre.

« Vous avez demandé des secours. Ceux qui les avaient vous ont enfermés ici. Nous savons ce qu’ils vous ont fait. »

Une tuile glisse du toit d’en face et se brise dans la rue.

Éléonore ouvre le registre.

« Alaric, fils de Thomas. »

Une voix monte de la rue.

« Présent. »

Éléonore relève la tête.

« Marguerite, épouse d’Étienne. »

« Présente. »

Quelqu’un d’autre lit le troisième nom.

Éléonore suit du doigt. Le quatrième. Le cinquième. Elle tourne la page. Elle en tourne une autre.

Vous avez déjà descendu dix marches quand Constance vous rappelle.

→ La barre

## La barre

« Monsieur ? »

« Oui ? »

« Vous entendez ces gens, dans la rue ? »

« Oui. »

Vous l’entendez rire.

« Tu vois, ma fille ? Lui aussi, il les entend. »

Toute la ville récite ses noms. Par-dessus, les deux cloches sonnent sans s’arrêter.

→ Le treuil

## Le treuil

Dans la cour, vous posez les mains sur la barre. Vous revoyez la femme au guichet, son enfant dans les bras.

*pensee_cordon = mains*

Il y a quinze ans, vous aviez gardé les deux mains sur votre lance.

*pensee_cordon = maladie*

Vous ne savez toujours pas si l’enfant était malade.

*pensee_cordon = enfant*

S’il a vécu, il a plus de quinze ans.

À droite des battants, une chaîne pend en boucle.

Vous la prenez à deux mains.

*Première traction sur la chaîne.*

## La chaîne

Le premier maillon vous échappe.

La chaîne file entre vos paumes. Vous la rattrapez à deux mains.

De l’autre côté des portes, quelqu’un frappe.

Trois coups. Un temps. Trois autres.

Vous remontez les mains le long de la chaîne, jusqu’à vous hisser sur la pointe des pieds.

*Deuxième traction sur la chaîne.*

## La barre

La barre monte d’un cran. Puis d’un autre.

Entre deux coups de cloche, vous entendez le cliquet retomber dans son encoche.

Vous lâchez un peu de chaîne. La barre tient.

Encore un cran.

Vous reprenez la chaîne.

*Troisième traction sur la chaîne.*

## Les portes de Karn

La barre dégage enfin les battants.

Vous posez les mains à plat sur le bois.

Vous poussez.

De l’autre côté, un homme laisse tomber sa lance. Les autres reculent.

La lumière du matin entre dans la cour.

Pour la première fois depuis deux cent quatre-vingt-dix-sept ans, les portes de Karn sont ouvertes.

- Apporter le remède au médecin. → Les secours · *remede_livre = 1, fiole_ysilde = 0*

## Les secours

Au pied du rempart, le vieil homme vous retient par le bras.

« Vous apportez les remèdes ? »

Cette fois, vous avez une réponse.

« Oui. »

Vous déposez la fiole dans ses mains tremblantes.

« Nous avions commencé à croire que vous ne viendriez jamais. »

« Je suis désolé pour le retard. »

Il vous sourit.

« Vous êtes là. C’est l’essentiel. »

Ses doigts se referment sur le verre.

Les cloches se taisent.

Là-haut, les chaînes d’argent tombent sur le plancher. Constance se frotte les poignets.

Dans la cour, Anselme vous dévisage.

*medaillon_montre_karn = 1*

« Je vous reconnais. Sur la route de Brumeval… Il pleuvait à verse, ce soir-là. »

*medaillon_montre_karn ≠ 1*

« Pardonnez-moi… Est-ce qu’on se connaît ? »

→ Le parvis

## Le parvis

Un des hommes restés dehors montre l’escalier du rempart.

« C’est mon frère. »

Colin descend assis, une marche à la fois.

Son frère fait un pas pour aller l’aider. Son chef le retient par l’épaule.

« On a des ordres. »

Le soldat regarde la main sur son épaule.

« Alors donnez-m’en d’autres. »

Il va chercher Colin. Quand il revient sur le parvis, il y a déjà six hommes dans la cour à aider les gens à sortir.

*choix_garcon = voyage*

Aldren et le fils de la couturière soutiennent Constance. Éléonore les suit avec le registre sous le bras.

*choix_garcon ≠ voyage*

Deux soldats aident Éléonore à soutenir sa mère. Vous la débarrassez du registre.

Éléonore tend une feuille à l’un des soldats.

« On m’a demandé de vous remettre ça. »

Il suit du doigt le nombre de lits, corrigé quatre fois.

« C’est de quand ? »

« D’hier. Elle l’a corrigée ce matin. »

- Reprendre le chemin de Brumeval. → [Le poste](08-Les-retours.md#le-poste) · *lettre_perrine = 0, lettre_livree = 1*
