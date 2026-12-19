class_name ColherDoAnguDoQuintal
extends RefCounted

## Fatia 3408: Colher do angu, a colher de pau do angu que mexia o almoco da vila e servia de relogio de cozido.

const PRECO_COLHERANGU := 9071
const GORJETA_COLHERANGU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHERANGU)
	comprada = true

static func gorjeta_colherangu() -> int:
	return GORJETA_COLHERANGU if comprada else 0
