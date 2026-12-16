extends RefCounted
class_name GamelaDaSede

## Fatia 698: cada visita rende +R$11
## a gamela que refrescava a água da roda

const PRECO_GAMELA := 952
const GORJETA_GAMELA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAMELA):
		return false
	comprada = true
	return true

static func gorjeta_gamela() -> int:
	if comprada:
		return GORJETA_GAMELA
	return 0
