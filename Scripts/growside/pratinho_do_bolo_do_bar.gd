class_name PratinhoDoBoloDoBar
extends RefCounted

## Fatia 3023: o pratinho do bolo do bar de louça branca media a fatia justa da tarde e a visita que serviu o pratinho do bolo dividiu o último pedaço com o colega e cada visita rendia prata

const PRECO_PRATINHOBOLO := 7918
const GORJETA_PRATINHOBOLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATINHOBOLO)
	comprada = true

static func gorjeta_pratinhobolo() -> int:
	return GORJETA_PRATINHOBOLO if comprada else 0
