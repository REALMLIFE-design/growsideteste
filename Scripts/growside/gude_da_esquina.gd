class_name GudeDaEsquina
extends RefCounted

## Fatia 1809: o gude da esquina desenhava o traçado no chão da calçada e a molecada que jogava o gude da esquina disputava as bolinhas até o jantar e cada visita rendia prata

const PRECO_gude := 4276
const GORJETA_gude := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gude)
	comprada = true

static func gorjeta_gude() -> int:
	return GORJETA_gude if comprada else 0
