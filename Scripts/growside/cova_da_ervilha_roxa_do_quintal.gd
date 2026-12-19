class_name CovaDaErvilhaRoxaDoQuintal
extends RefCounted

## Fatia 3171: ervilha roxa que trepa no arame do quintal

const PRECO_COVAERVILHAROXA := 8362
const GORJETA_COVAERVILHAROXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAERVILHAROXA)
	comprada = true

static func gorjeta_covaervilharoxa() -> int:
	return GORJETA_COVAERVILHAROXA if comprada else 0
