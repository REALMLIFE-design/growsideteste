class_name SucoDoBar
extends RefCounted

## Fatia 1808: o suco do bar batia a laranja na hora na coifa do balcão e o fregues que pedia o suco do bar esperava vendo a fruta ser cortada e cada visita rendia prata

const PRECO_suco := 4273
const GORJETA_suco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_suco)
	comprada = true

static func gorjeta_suco() -> int:
	return GORJETA_suco if comprada else 0
