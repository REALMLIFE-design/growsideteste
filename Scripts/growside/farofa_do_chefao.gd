extends RefCounted
class_name FarofaDoChefao

## Fatia 878: cada visita rende +R$11
## a farofa que o chefao distribuía no fecho do dia

const PRECO_FAROFA := 1492
const GORJETA_FAROFA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FAROFA):
		return false
	comprada = true
	return true

static func gorjeta_farofa() -> int:
	if comprada:
		return GORJETA_FAROFA
	return 0
