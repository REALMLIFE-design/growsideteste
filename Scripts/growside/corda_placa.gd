extends RefCounted
class_name CordaDaPlaca

## Fatia 675: cada visita rende +R$11
## a corda que pendurava o anuncio novo

const PRECO_CORDA_PLACA := 883
const GORJETA_CORDA_PLACA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORDA_PLACA):
		return false
	comprada = true
	return true

static func gorjeta_corda_placa() -> int:
	if comprada:
		return GORJETA_CORDA_PLACA
	return 0
