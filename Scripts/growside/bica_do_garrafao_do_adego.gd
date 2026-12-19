class_name BicaDoGarrafaoDoAdego
extends RefCounted

## Fatia 3295: A bica do garrafa-o de vidro do adego, gota a gota, respeitando a paciencia de quem espera.

const PRECO_BICAGARRAFAO := 8734
const GORJETA_BICAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICAGARRAFAO)
	comprada = true

static func gorjeta_gorjeta_bicagarrafao() -> int:
	return GORJETA_BICAGARRAFAO if comprada else 0
