class_name TabuaDoMuralDoPonto
extends RefCounted

## Fatia 3451: Tabua do mural, a tabua do mural no ponto fixava recados e trazia vizinho de volta.

const PRECO_MURAL := 9114
const GORJETA_MURAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL)
	comprada = true

static func gorjeta_mural() -> int:
	return GORJETA_MURAL if comprada else 0
