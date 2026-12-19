class_name EnxadaDoCanteiroDoQuintal
extends RefCounted

## Fatia 3421: Enxada do canteiro, a enxada no canteiro do quintal revolvia a terra e preparava a semeadura da semana.

const PRECO_ENXADACANTEIRO := 9084
const GORJETA_ENXADACANTEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENXADACANTEIRO)
	comprada = true

static func gorjeta_enxadacanteiro() -> int:
	return GORJETA_ENXADACANTEIRO if comprada else 0
