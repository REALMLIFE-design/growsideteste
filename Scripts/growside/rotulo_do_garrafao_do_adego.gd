class_name RotuloDoGarrafaoDoAdego
extends RefCounted

## Fatia 3355: O rotulo de papel do garrafa-o do adego, escrito a mao e relaminado pelo tempo inteiro.

const PRECO_ROTULOGARRAFAO := 8914
const GORJETA_ROTULOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROTULOGARRAFAO)
	comprada = true

static func gorjeta_rotulogarrafao() -> int:
	return GORJETA_ROTULOGARRAFAO if comprada else 0
