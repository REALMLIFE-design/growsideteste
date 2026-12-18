class_name CovaDaSerralhaRoxaDoQuintal
extends RefCounted

## Fatia 3176: serralha roxa que amarga mas cura

const PRECO_COVASERRALHAROXA := 8377
const GORJETA_COVASERRALHAROXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVASERRALHAROXA)
	comprada = true

static func gorjeta_covaserralharoxa() -> int:
	return GORJETA_COVASERRALHAROXA if comprada else 0
