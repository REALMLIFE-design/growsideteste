class_name FosforinhoDoBar
extends RefCounted

## Fatia 1738: o fosforinho do bar acendia de graça no pote do balcão e o fregues que pegava o fosforinho do bar devolvia o pote cheio no outro dia e cada visita rendia prata

const PRECO_fosforinho := 4063
const GORJETA_fosforinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fosforinho)
	comprada = true

static func gorjeta_fosforinho() -> int:
	return GORJETA_fosforinho if comprada else 0
