class_name FrascosDeErvasDaEsquina
extends RefCounted

## Fatia 3543: Frascos de ervas, os frascos de ervas na esquina guardavam as ervas do cha e perfumavam a banca.

const PRECO_ERVAS := 9206
const GORJETA_ERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS)
	comprada = true

static func gorjeta_ervas() -> int:
	return GORJETA_ERVAS if comprada else 0
