extends RefCounted
class_name CartuchoDaRifa

## Fatia 494: o cartucho de papel pautado que recarrega o
## bloquinho da rifa, comprado por R$340: cada bilhete
## vendido com a pauta certinha rende +R$10 da comissão
## do papel que não acaba na hora do corre.

const PRECO_CARTUCHO := 340
const GORJETA_CARTUCHO := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CARTUCHO):
		return false
	comprado = true
	return true

static func gorjeta_cartucho() -> int:
	if comprado:
		return GORJETA_CARTUCHO
	return 0
