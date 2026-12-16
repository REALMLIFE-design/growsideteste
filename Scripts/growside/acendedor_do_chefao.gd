extends RefCounted
class_name AcendedorDoChefao

## Fatia 826: cada visita rende +R$11
## o acendedor que acendia o cigarro do chefao antes dele pedir

const PRECO_ACENDEDOR := 1336
const GORJETA_ACENDEDOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ACENDEDOR):
		return false
	comprada = true
	return true

static func gorjeta_acendedor() -> int:
	if comprada:
		return GORJETA_ACENDEDOR
	return 0
