class_name CestoDePaoDeQueijoDoQuintal
extends RefCounted

## Fatia 3497: Cesto de pao de queijo, o cesto de pao de queijo no quintal guardava o pao de queijo e cheirava lanche da tarde.

const PRECO_QUEIJO := 9160
const GORJETA_QUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJO)
	comprada = true

static func gorjeta_queijo() -> int:
	return GORJETA_QUEIJO if comprada else 0
