extends RefCounted
class_name PingenteDoChefao

## Fatia 502: o pingente de ouro que pesa no peito do
## chefão, comprado por R$364: cada entrega feita com o
## brilho no pescoço rende +R$11 da consideração do
## pessoal que viu a corrente e bateu continência.

const PRECO_PINGENTE := 364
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
