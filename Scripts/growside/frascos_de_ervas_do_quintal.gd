class_name FrascosDeErvasDoQuintal
extends RefCounted

## Fatia 3513: Frascos de ervas, os frascos de ervas no quintal guardavam as ervas do cha e perfumavam a varanda.

const PRECO_ERVAS := 9176
const GORJETA_ERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS)
	comprada = true

static func gorjeta_ervas() -> int:
	return GORJETA_ERVAS if comprada else 0
