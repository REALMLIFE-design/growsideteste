class_name GamelaDoFigoDaEsquina
extends RefCounted

## Fatia 3234: gamela de madeira onde o figo e lavado antes da venda

const PRECO_GAMELAFIGO := 8551
const GORJETA_GAMELAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELAFIGO)
	comprada = true

static func gorjeta_gamelafigo() -> int:
	return GORJETA_GAMELAFIGO if comprada else 0
