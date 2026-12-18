class_name ChuvaDeVeraoDoQuintal
extends RefCounted

## Fatia 2216: a chuva de verao do quintal refrescou a tarde no telhado e cada visita rendia prata

const PRECO_CHUVAVERAO := 5497
const GORJETA_CHUVAVERAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHUVAVERAO)
	comprada = true

static func gorjeta_chuvaverao() -> int:
	return GORJETA_CHUVAVERAO if comprada else 0
