class_name GanchoDoGarrafaoDoAdego
extends RefCounted

## Fatia 3380: O gancho de parede do adego, onde o garrafa-o descansa de cabeca pra baixo depois do dia.

const PRECO_GANCHOGARRAFAO := 8989
const GORJETA_GANCHOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GANCHOGARRAFAO)
	comprada = true

static func gorjeta_ganchogarrafao() -> int:
	return GORJETA_GANCHOGARRAFAO if comprada else 0
