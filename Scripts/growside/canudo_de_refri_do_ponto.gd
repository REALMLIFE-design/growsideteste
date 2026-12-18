class_name CanudoDeRefriDoPonto
extends RefCounted

## Fatia 2227: canudo de refri guardado no vidro do balcao e cada visita rendia prata

const PRECO_CANUDOREFRI := 5530
const GORJETA_CANUDOREFRI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANUDOREFRI)
	comprada = true

static func gorjeta_canudorefri() -> int:
	return GORJETA_CANUDOREFRI if comprada else 0
