class_name FruteiraDoQuintal
extends RefCounted

## Fatia 2266: fruteira do quintal cheia do pe da casa e cada visita rendia prata

const PRECO_FRUTEIRA := 5647
const GORJETA_FRUTEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRUTEIRA)
	comprada = true

static func gorjeta_fruteira() -> int:
	return GORJETA_FRUTEIRA if comprada else 0
