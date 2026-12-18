class_name BombaDeChoppDoBar
extends RefCounted

## Fatia 2163: a bomba de chope do bar puxava a pressão do barril na torneira de sempre e cada visita rendia prata

const PRECO_BOMBACHOPP := 5338
const GORJETA_BOMBACHOPP := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOMBACHOPP)
	comprada = true

static func gorjeta_bombachopp() -> int:
	return GORJETA_BOMBACHOPP if comprada else 0
