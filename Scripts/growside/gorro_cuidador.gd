extends RefCounted
class_name GorroDoCuidador

## Fatia 406: o gorro de palha que o Nino entrega pra cada cuidador
## da gangue, comprado no celular por R$260: cuidador protegido do sol
## rende brisa extra a cada ciclo de cuidado do roçado.

const PRECO_GORRO := 260
const BRISA_POR_CICLO := 2

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GORRO):
		return false
	comprada = true
	return true

static func brisa_cuidador() -> int:
	if comprada:
		return BRISA_POR_CICLO
	return 0
