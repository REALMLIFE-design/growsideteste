class_name CovaDoAbacaxiDoQuintal
extends RefCounted

## Fatia 3351: Cova do abacaxi no quintal, coroa plantada de resto de feira que virou fruta de verdade.

const PRECO_COVAABACAXI := 8902
const GORJETA_COVAABACAXI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAABACAXI)
	comprada = true

static func gorjeta_covaabacaxi() -> int:
	return GORJETA_COVAABACAXI if comprada else 0
