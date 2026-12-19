class_name FrascosDeOleoEssencialDoAdega
extends RefCounted

## Fatia 3461: Frascos de oleo essencial, os frascos de oleo essencial na adega perfumavam o cantinho e acalmavam a roda.

const PRECO_ESSENCIAL := 9124
const GORJETA_ESSENCIAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESSENCIAL)
	comprada = true

static func gorjeta_essencial() -> int:
	return GORJETA_ESSENCIAL if comprada else 0
