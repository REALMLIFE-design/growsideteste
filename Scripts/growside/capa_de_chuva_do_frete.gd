extends RefCounted
class_name CapaDeChuvaDoFrete

## Fatia 507: a capa de chuva amarela pendurada na garupa
## da moto do sucata, comprada por R$379: cada frete
## entregue debaixo de chuva com a capa postada rende
## +R$11 de gorjeta da carga chegando sequinha de novo.

const PRECO_CAPA := 379
const GORJETA_CAPA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CAPA):
		return false
	comprado = true
	return true

static func gorjeta_capa() -> int:
	if comprado:
		return GORJETA_CAPA
	return 0
