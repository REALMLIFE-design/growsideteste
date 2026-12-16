extends RefCounted
class_name BicoDaTinta

## Fatia 513: o bico de tinta que marca a lata de óleo com
## o nome do set, comprado por R$397: cada venda de óleo
## com a lata marcada rende +R$11 da gorjeta do cliente
## que voltou pelo rótulo.

const PRECO_BICO := 397
const GORJETA_BICO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_BICO):
		return false
	comprado = true
	return true

static func gorjeta_bico() -> int:
	if comprado:
		return GORJETA_BICO
	return 0
