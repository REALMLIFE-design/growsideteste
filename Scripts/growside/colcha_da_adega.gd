class_name ColchaDaAdega
extends RefCounted

## Fatia 2345: colcha de fuxico cobria a rede e cada visita rendia prata

const PRECO_COLCHA := 5884
const GORJETA_COLCHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLCHA)
	comprada = true

static func gorjeta_colcha() -> int:
	return GORJETA_COLCHA if comprada else 0
