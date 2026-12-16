extends RefCounted
class_name CordaDoPonto

## Fatia 670: cada visita rende +R$11
## a corda que fechava a rua na festa

const PRECO_CORDA := 868
const GORJETA_CORDA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORDA):
		return false
	comprada = true
	return true

static func gorjeta_corda() -> int:
	if comprada:
		return GORJETA_CORDA
	return 0
