class_name FundoDoGarrafaoDoAdego
extends RefCounted

## Fatia 3350: O fundo grosso do garrafa-o do adego, base de vidro que guarda o ultimo dedo da garrafa.

const PRECO_FUNDOGARRAFAO := 8899
const GORJETA_FUNDOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNDOGARRAFAO)
	comprada = true

static func gorjeta_fundogarrafao() -> int:
	return GORJETA_FUNDOGARRAFAO if comprada else 0
