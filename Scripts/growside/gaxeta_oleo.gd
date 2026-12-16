extends RefCounted
class_name GaxetaDoOleo

## Fatia 780: cada visita rende +R$11
## a gaxeta que acabou com o vazamento que manchava o piso do posto

const PRECO_GAXETA := 1198
const GORJETA_GAXETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAXETA):
		return false
	comprada = true
	return true

static func gorjeta_gaxeta() -> int:
	if comprada:
		return GORJETA_GAXETA
	return 0
