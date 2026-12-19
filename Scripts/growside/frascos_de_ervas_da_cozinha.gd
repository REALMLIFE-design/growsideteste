class_name FrascosDeErvasDaCozinha
extends RefCounted

## Fatia 3554: Frascos de ervas da cozinha, os frascos de ervas da cozinha guardavam as ervas do cha e perfumavam a casa.

const PRECO_ERVAS := 9217
const GORJETA_ERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS)
	comprada = true

static func gorjeta_ervas() -> int:
	return GORJETA_ERVAS if comprada else 0
