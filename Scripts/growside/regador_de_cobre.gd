extends RefCounted
class_name RegadorDeCobre

## Fatia 480: o regador de cobre polido que a Vovó guardava
## no galpão, comprado por R$316: cada colheita regada
## com o cobre brilhando rende +R$10 do ribeirinho contente.

const PRECO_REGADOR := 316
const GORJETA_REGADOR := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_REGADOR):
		return false
	comprado = true
	return true

static func gorjeta_cobre() -> int:
	if comprado:
		return GORJETA_REGADOR
	return 0
