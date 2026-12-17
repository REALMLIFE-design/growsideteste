extends RefCounted
class_name OleoDaCatraca

## Fatia 368: o óleo da latinha que deixa a catraca do ônibus girando
## macio, comprado no celular por R$240: catraca que gira liso deixa
## a freguesia embarcar feliz e rende o bônus do giro macio.

const PRECO_OLEO := 240
const BONUS_GIRO_MACIO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_OLEO):
		return false
	comprada = true
	return true

static func giro_macio() -> int:
	if comprada:
		return BONUS_GIRO_MACIO
	return 0
