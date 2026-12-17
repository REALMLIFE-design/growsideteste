extends RefCounted
class_name CercaDoQuintal

## Fatia 580: a cerca de piquenique que protege
## a horta do quintal, comprada por
## R$598: cada visita rende +R$11 do cuidado
## do vizinho que admirou a horta cercada.

const PRECO_CERCA := 598
const GORJETA_CERCA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CERCA):
		return false
	comprada = true
	return true

static func gorjeta_cerca() -> int:
	if comprada:
		return GORJETA_CERCA
	return 0
