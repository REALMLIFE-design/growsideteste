extends RefCounted
class_name GarrafeiraDaAdega

## Fatia 752: cada visita rende +R$11
## a garrafeira que guardava a garrafa boa pro dia de festa

const PRECO_GARRAFEIRA := 1114
const GORJETA_GARRAFEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GARRAFEIRA):
		return false
	comprada = true
	return true

static func gorjeta_garrafeira() -> int:
	if comprada:
		return GORJETA_GARRAFEIRA
	return 0
