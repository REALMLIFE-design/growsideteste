class_name GarrafaTermicaDaAdega
extends RefCounted

## Fatia 2030: a garrafa termica da adega manteve o quentinho da bebida com a tampa apertada de sempre e o fregues que encheu o copo na garrafa termica da adega e cada visita rendia prata

const PRECO_GARRAFATERMICA := 4939
const GORJETA_GARRAFATERMICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFATERMICA)
	comprada = true

static func gorjeta_garrafatermica() -> int:
	return GORJETA_GARRAFATERMICA if comprada else 0
