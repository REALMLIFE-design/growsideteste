class_name FrascosDeErvasDoAdega
extends RefCounted

## Fatia 3502: Frascos de ervas, os frascos de ervas na adega guardavam as ervas da casa e perfumavam o cha.

const PRECO_ERVAS := 9165
const GORJETA_ERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS)
	comprada = true

static func gorjeta_ervas() -> int:
	return GORJETA_ERVAS if comprada else 0
