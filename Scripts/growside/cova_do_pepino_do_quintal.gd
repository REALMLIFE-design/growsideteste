class_name CovaDoPepinoDoQuintal
extends RefCounted

## Fatia 3076: a cova do pepino do quintal correu a cipa no chão seco do canteiro da beira e a visita que colheu o pepino da cova levou a salada fresca do almoco e cada visita rendia prata

const PRECO_COVAPEPINO := 8077
const GORJETA_COVAPEPINO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPEPINO)
	comprada = true

static func gorjeta_covapepino() -> int:
	return GORJETA_COVAPEPINO if comprada else 0
