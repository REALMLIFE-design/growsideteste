class_name FrascosDeErvasDoPonto
extends RefCounted

## Fatia 3523: Frascos de ervas, os frascos de ervas no ponto guardavam as ervas do cha e perfumavam o balcao.

const PRECO_ERVAS := 9186
const GORJETA_ERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS)
	comprada = true

static func gorjeta_ervas() -> int:
	return GORJETA_ERVAS if comprada else 0
