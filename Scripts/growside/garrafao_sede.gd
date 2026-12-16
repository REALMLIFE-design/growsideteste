extends RefCounted
class_name GarrafaoDaSede

## Fatia 724: cada visita rende +R$11
## o garrafao que sustentava a mesa no calor da tarde

const PRECO_GARRAFAO := 1030
const GORJETA_GARRAFAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GARRAFAO):
		return false
	comprada = true
	return true

static func gorjeta_garrafao() -> int:
	if comprada:
		return GORJETA_GARRAFAO
	return 0
