class_name CanoDeGasDaAdega
extends RefCounted

## Fatia 2645: o cano de gas da adega que o Seu Pires consertava com abraçadeira e fe, e ninguem entendia como ainda funcionava

const PRECO_CANOGAS := 6784
const GORJETA_CANOGAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANOGAS)
	comprada = true

static func gorjeta_canogas() -> int:
	return GORJETA_CANOGAS if comprada else 0
