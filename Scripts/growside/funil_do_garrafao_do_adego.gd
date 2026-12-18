class_name FunilDoGarrafaoDoAdego
extends RefCounted

## Fatia 3175: funil amassado que enche o garrafao sem derramar

const PRECO_FUNILGARRAFAO := 8374
const GORJETA_FUNILGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILGARRAFAO)
	comprada = true

static func gorjeta_funilgarrafao() -> int:
	return GORJETA_FUNILGARRAFAO if comprada else 0
