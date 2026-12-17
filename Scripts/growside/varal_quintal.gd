extends RefCounted
class_name VaralDoQuintal

## Fatia 632: o varal que estendia
## a colheita na sombra, comprado
## por R$754: cada visita rende +R$11
## do cheiro que fica na
## roupa.

const PRECO_VARAL := 754
const GORJETA_VARAL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VARAL):
		return false
	comprada = true
	return true

static func gorjeta_varal() -> int:
	if comprada:
		return GORJETA_VARAL
	return 0
