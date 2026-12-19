class_name CanudoDeRefriDoBar
extends RefCounted

## Fatia 2108: o canudo de refri do bar soprou as bolhas do copo com o papel amolecendo de sempre e o fregues que bebeu pelo canudo de refri do bar e cada visita rendia prata

const PRECO_CANUDOREFRI := 5173
const GORJETA_CANUDOREFRI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANUDOREFRI)
	comprada = true

static func gorjeta_canudorefri() -> int:
	return GORJETA_CANUDOREFRI if comprada else 0
