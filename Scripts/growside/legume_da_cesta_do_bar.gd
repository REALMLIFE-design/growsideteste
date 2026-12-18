class_name LegumeDaCestaDoBar
extends RefCounted

## Fatia 2218: o legume da cesta do bar completou o petisco da casa e cada visita rendia prata

const PRECO_LEGUMESTA := 5503
const GORJETA_LEGUMESTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEGUMESTA)
	comprada = true

static func gorjeta_legumesta() -> int:
	return GORJETA_LEGUMESTA if comprada else 0
