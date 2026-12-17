extends RefCounted
class_name CordaDoFrete

## Fatia 389: a corda de sisal que o Nino trança no garupa da moto,
## comprada no celular por R$210: encomenda amarrada firme não
## espalha na quebrada e o frete no prazo rende a gorjeta da corda.

const PRECO_CORDA := 210
const GORJETA_FIRME := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORDA):
		return false
	comprada = true
	return true

static func embalado_firme() -> int:
	if comprada:
		return GORJETA_FIRME
	return 0
