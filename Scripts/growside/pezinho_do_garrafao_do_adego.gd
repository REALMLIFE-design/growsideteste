class_name PezinhoDoGarrafaoDoAdego
extends RefCounted

## Fatia 3315: O pezinho de palha trançada sob o garrafa-o do adego, pra vidro nao cantar no balcao de pedra.

const PRECO_PEZINHOGARRAFAO := 8794
const GORJETA_PEZINHOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEZINHOGARRAFAO)
	comprada = true

static func gorjeta_pezinhogarrafao() -> int:
	return GORJETA_PEZINHOGARRAFAO if comprada else 0
