class_name GuardanapoDoArrozDoBar
extends RefCounted

## Fatia 3063: o guardanapo do arroz do bar de papel tosco cobria a tigela até a hora de servir e a visita que guardou o guardanapo do arroz deixou a mesa limpa pra próxima e cada visita rendia prata

const PRECO_GUARDANAPOARROZ := 8038
const GORJETA_GUARDANAPOARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDANAPOARROZ)
	comprada = true

static func gorjeta_guardanapoarroz() -> int:
	return GORJETA_GUARDANAPOARROZ if comprada else 0
