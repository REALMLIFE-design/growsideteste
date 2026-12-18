class_name CovaDoChuchuDoQuintal
extends RefCounted

## Fatia 2921: a cova do chuchu do quintal pendia do arame do varal e a visita que colheu o chuchu da cova levou o ensopado da tarde da vovo e cada visita rendia prata

const PRECO_COVACHUCHU := 7612
const GORJETA_COVACHUCHU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACHUCHU)
	comprada = true

static func gorjeta_covachuchu() -> int:
	return GORJETA_COVACHUCHU if comprada else 0
