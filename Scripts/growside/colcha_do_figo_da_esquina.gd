class_name ColchaDoFigoDaEsquina
extends RefCounted

## Fatia 3279: colcha de retalhos que cobre o figo na virada do dia

const PRECO_COLCHAFIGO := 8686
const GORJETA_COLCHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLCHAFIGO)
	comprada = true

static func gorjeta_colchafigo() -> int:
	return GORJETA_COLCHAFIGO if comprada else 0
