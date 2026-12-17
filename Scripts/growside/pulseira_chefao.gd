extends RefCounted
class_name PulseiraDoChefao

## Fatia 393: a pulseira de couro que o Chefão ganha de presente na
## assinatura do contrato, comprada no celular por R$250: contrato
## cumprido com a pulseira no pulso dele rende a cortesia do couro.

const PRECO_PULSEIRA := 250
const CORTESIA_COURO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PULSEIRA):
		return false
	comprada = true
	return true

static func cortesia_couro() -> int:
	if comprada:
		return CORTESIA_COURO
	return 0
