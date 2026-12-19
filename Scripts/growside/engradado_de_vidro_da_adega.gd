class_name EngradadoDeVidroDaAdega
extends RefCounted

## Fatia 2115: o engradado de vidro da adega esperou o caminhão da semana com o palha rasgado de sempre e o fregues que conferiu o engradado de vidro da adega e cada visita rendia prata

const PRECO_ENGRAVIDRO := 5194
const GORJETA_ENGRAVIDRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENGRAVIDRO)
	comprada = true

static func gorjeta_engravidro() -> int:
	return GORJETA_ENGRAVIDRO if comprada else 0
