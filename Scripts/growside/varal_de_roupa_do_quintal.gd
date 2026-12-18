class_name VaralDeRoupaDoQuintal
extends RefCounted

## Fatia 1243: o varal de roupa no quintal estendia camiseta lavada no sol do campo e a visita chegava com cheiro de roupa limpa e ficava mais tempo e cada visita rendia prata

const PRECO_VARAL := 2590
const GORJETA_VARAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARAL)
	comprada = true

static func gorjeta_varal() -> int:
	return GORJETA_VARAL if comprada else 0
