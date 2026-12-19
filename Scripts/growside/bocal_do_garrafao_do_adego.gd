class_name BocalDoGarrafaoDoAdego
extends RefCounted

## Fatia 3320: O bocal largo do garrafa-o do adego, por onde entra o ar e sai o cheiro de cerveja boa.

const PRECO_BOCALGARRAFAO := 8809
const GORJETA_BOCALGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOCALGARRAFAO)
	comprada = true

static func gorjeta_bocalgarrafao() -> int:
	return GORJETA_BOCALGARRAFAO if comprada else 0
