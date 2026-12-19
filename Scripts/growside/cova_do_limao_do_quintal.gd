class_name CovaDoLimaoDoQuintal
extends RefCounted

## Fatia 3251: limao galego do quintal que tempera o caldo e cura o resfriado

const PRECO_COVALIMAO := 8602
const GORJETA_COVALIMAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVALIMAO)
	comprada = true

static func gorjeta_covalimao() -> int:
	return GORJETA_COVALIMAO if comprada else 0
