class_name EspelhoDoBalcãoDaAdega
extends RefCounted

## Fatia 1540: o espelho do balcão da adega duplicava as fileiras de garrafa e o fregues que se via no espelho pedia a mesma dose de sempre e cada visita rendia prata

const PRECO_espelhobalcao := 3469
const GORJETA_espelhobalcao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espelhobalcao)
	comprada = true

static func gorjeta_espelhobalcao() -> int:
	return GORJETA_espelhobalcao if comprada else 0
