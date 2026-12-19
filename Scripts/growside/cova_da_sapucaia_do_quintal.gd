class_name CovaDaSapucaiaDoQuintal
extends RefCounted

## Fatia 3371: Cova da sapucaia no quintal, castanha de cuia dura que abre no chao e alimenta os sapos.

const PRECO_COVASAPUCAIA := 8962
const GORJETA_COVASAPUCAIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVASAPUCAIA)
	comprada = true

static func gorjeta_covasapucaia() -> int:
	return GORJETA_COVASAPUCAIA if comprada else 0
