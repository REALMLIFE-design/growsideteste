class_name SaleiroDoBar
extends RefCounted

## Fatia 2378: Saleiro de estanho no balcao do bar e cada visita rendia prata

const PRECO_saleiro := 5983
const GORJETA_saleiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_saleiro)
	comprada = true

static func gorjeta_saleiro() -> int:
	return GORJETA_saleiro if comprada else 0
