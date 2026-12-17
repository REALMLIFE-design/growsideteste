extends RefCounted
class_name EstepeDaRoca

## Fatia 524: o estepe em dia amarrado na traseira do
## caminhão, comprado por R$430: cada encomenda entregue com
## o estepe de bolso rende +R$11 da gorjeta da estrada sem
## susto.

const PRECO_ESTEPE := 430
const GORJETA_ESTEPE := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_ESTEPE):
		return false
	comprado = true
	return true

static func gorjeta_estepe() -> int:
	if comprado:
		return GORJETA_ESTEPE
	return 0
