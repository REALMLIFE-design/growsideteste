extends RefCounted
class_name BauDaMoto

## Fatia 484: o baú plástico que o Levi amarra na garupa da moto
## para o frete, comprado por R$320: cada entrega no prazo
## com o baú fechado rende +R$11 da carga seca de chuva.

const PRECO_BAU := 320
const GORJETA_BAU := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_BAU):
		return false
	comprado = true
	return true

static func gorjeta_bau() -> int:
	if comprado:
		return GORJETA_BAU
	return 0
