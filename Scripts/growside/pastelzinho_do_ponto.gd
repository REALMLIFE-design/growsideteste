extends RefCounted
class_name PastelzinhoDoPonto

## Fatia 840: cada visita rende +R$11
## o pastelzinho de feira que o dono do ponto distribuia enquanto o servico esperava

const PRECO_PASTELZINHO := 1378
const GORJETA_PASTELZINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PASTELZINHO):
		return false
	comprada = true
	return true

static func gorjeta_pastelzinho() -> int:
	if comprada:
		return GORJETA_PASTELZINHO
	return 0
