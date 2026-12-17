extends RefCounted
class_name LetraDaPlaca

## Fatia 662: cada visita rende +R$11
## a letra que ficava torta de proposito

const PRECO_LETRA := 844
const GORJETA_LETRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LETRA):
		return false
	comprada = true
	return true

static func gorjeta_letra() -> int:
	if comprada:
		return GORJETA_LETRA
	return 0
