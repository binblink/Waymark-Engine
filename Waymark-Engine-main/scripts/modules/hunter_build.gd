extends RefCounted

const STATS := ["Force", "Agilité", "Intelligence", "Éloquence", "Perception"]
const KEYS := ["force", "agilite", "intelligence", "eloquence", "perception"]
const PROFILES := ["Le Vétéran", "Le Bretteur", "Le Traqueur", "Le Diplomate", "L’Investigateur", "Profil libre", "Le Chasseur"]
const BASE := [[7,4,3,3,5], [5,7,3,4,3], [4,5,3,3,7], [3,3,5,7,4], [3,3,7,4,5], [1,1,1,1,1], [5,5,3,4,5]]
const STYLES := [
	"Vous encaissez, puis vous frappez fort.",
	"Vous esquivez et vous rendez le coup.",
	"Vous repérez les pièges et vous voyez venir les coups.",
	"Vous parlez avant de frapper. Parfois pendant.",
	"Vous cherchez la faille. L’épée, c’est après.",
	"Choisissez vos points forts, votre talent et votre équipement.",
	"Vous retrouvez des gens qui auraient préféré rester perdus."
]
const TALENTS := ["Endurci", "Riposte", "Instinct", "Marchandage", "Esprit analytique"]
const EFFECTS := [
	"Vous encaissez moins de dégâts.",
	"Chaque esquive réussie offre une contre-attaque.",
	"Bonus aux jets de discrétion et de détection.",
	"Les marchands vous accordent de meilleurs prix.",
	"Bonus aux jets de déduction et de connaissance."
]
const KITS := [
	["Épée longue", "Cotte de mailles"], ["Rapière", "Armure légère"],
	["Épée courte", "Nécessaire de crochetage"], ["Épée", "Vêtements élégants"],
	["Épée", "Nécessaire d’investigation"]
]
const MEMORIES := [
	"À la dernière charge, vous avez tenu le pont jusqu’à la nuit. Le capitaine a eu la médaille. Vous avez gardé le pont.",
	"Votre maître disait que la première touche décidait du duel. Il a changé d’avis le jour où vous avez esquivé la sienne.",
	"Le déserteur avait effacé ses traces dans la neige. Son chien, lui, était ravi de vous montrer le chemin.",
	"Une fois, vous avez négocié la reddition d’une garnison autour d’un pichet de vin. On vous doit encore le prix du pichet.",
	"Le prévôt avait un témoin, un mobile et une confession. Vous aviez une lettre datée du lendemain du meurtre.",
	"De vos années de guerre, vous avez gardé quelques leçons et une profonde méfiance envers ceux qui donnent les ordres.",
	"Le déserteur avait effacé ses traces dans la neige. Son chien, lui, était ravi de vous montrer le chemin."
]
const CUSTOM := 5
# Preserve historic indices for old saves and the six portraits on the atlas.
const HUNTER := 6
var index := HUNTER
var allocations := BASE.duplicate(true)
var custom_kit := 0
var custom_talent := 0

func remaining() -> int:
	var left := 22
	for amount in allocations[index]:
		left -= int(amount)
	return left

func change(stat: int, delta: int) -> void:
	if index != CUSTOM:
		return
	var target := int(allocations[index][stat]) + delta
	if target >= BASE[index][stat] and target <= 8 and delta <= remaining():
		allocations[index][stat] = target

func talent() -> int:
	if index == HUNTER: return TALENTS.find("Instinct")
	return custom_talent if index == CUSTOM else index

func kit() -> int:
	return custom_kit if index == CUSTOM else index

func equipment() -> Array:
	return ["Épée","Armure légère"] if index == HUNTER else KITS[kit()]

func health() -> int:
	return 20 + 3 * int(allocations[index][0])

func valid_name(raw: String) -> bool:
	var value := raw.strip_edges()
	return not value.is_empty() and not value.contains("[") and not value.contains("]") and not value.contains("{") and not value.contains("}")

func character(raw: String) -> Dictionary:
	if remaining() != 0 or not valid_name(raw):
		return {}
	var gear := equipment()
	var accessory := index != HUNTER and kit() in [2,4]
	var data := {
		"nom":raw.strip_edges(), "profil":PROFILES[index], "talent":TALENTS[talent()],
		"arme":gear[0], "equipement":gear[1], "pv":health(), "pv_max":health(),
		"couronnes":50, "destin":3, "heros":"ranger", "potions":0,
		"armure":gear[1] if not accessory else "",
		"accessoire":gear[1] if accessory else ""
	}
	for i in KEYS.size():
		data[KEYS[i]] = allocations[index][i]
	return data
