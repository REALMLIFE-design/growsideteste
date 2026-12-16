extends RefCounted
class_name CanudoDoVip

## Fatia 666: cada visita rende +R$11
## o canudo que dobrava a estrategia da mesa

const PRECO_CANUDO := 856
const GORJETA_CANUDO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANUDO):
		return false
	comprada = true
	return true

static func gorjeta_canudo() -> int:
	if comprada:
		return GORJETA_CANUDO
	return 0
