class_name GarrafinhaDaAdega
extends RefCounted

## Fatia 1635: a garrafinha da adega media a dose de cortesia do balcão pro freguês novo e o fregues que provava a garrafinha voltava pela dose grande e cada visita rendia prata

const PRECO_garrafinha := 3754
const GORJETA_garrafinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garrafinha)
	comprada = true

static func gorjeta_garrafinha() -> int:
	return GORJETA_garrafinha if comprada else 0
