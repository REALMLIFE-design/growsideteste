extends RefCounted
class_name FantasiaDaPlaca

## Fatia 819: cada visita rende +R$11
## a fantasia de papel crepom que a placa vestia na folia

const PRECO_FANTASIA := 1315
const GORJETA_FANTASIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FANTASIA):
		return false
	comprada = true
	return true

static func gorjeta_fantasia() -> int:
	if comprada:
		return GORJETA_FANTASIA
	return 0
