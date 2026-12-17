extends RefCounted
class_name PingenteDaVitrine

## Fatia 509: o pingente de espelhinho pendurado no
## retrovisor do caminhão da roça, comprado por R$385:
## cada encomenda que chega inteira com o pingente
## girando rende +R$11 da gorjeta do sinal de bom
## agouro da estrada.

const PRECO_PINGENTE := 385
const GORJETA_PINGENTE := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PINGENTE):
		return false
	comprado = true
	return true

static func gorjeta_pingente() -> int:
	if comprado:
		return GORJETA_PINGENTE
	return 0
