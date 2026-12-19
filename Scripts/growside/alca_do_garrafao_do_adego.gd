class_name AlcaDoGarrafaoDoAdego
extends RefCounted

## Fatia 3305: A alca de vime do garrafa-o do adego, trançada, que cabe a mao cheia do fregues de confianca.

const PRECO_ALCAGARRAFAO := 8764
const GORJETA_ALCAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALCAGARRAFAO)
	comprada = true

static func gorjeta_alcagarrafao() -> int:
	return GORJETA_ALCAGARRAFAO if comprada else 0
