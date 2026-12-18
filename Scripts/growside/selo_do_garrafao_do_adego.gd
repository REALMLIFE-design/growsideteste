class_name SeloDoGarrafaoDoAdego
extends RefCounted

## Fatia 3405: O selo de papel do garrafao, carimado à mão, que vale garantia no bairro inteiro e orgullo do adego.

const PRECO_SELOGARRAFAO := 9064
const GORJETA_SELOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SELOGARRAFAO)
	comprada = true

static func gorjeta_selogarrafao() -> int:
	return GORJETA_SELOGARRAFAO if comprada else 0
