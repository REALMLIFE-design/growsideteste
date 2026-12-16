extends RefCounted
class_name CervejeiraDaSede

## Fatia 776: cada visita rende +R$11
## a cervejeira que gelava a loira que fechava o dia no balcao

const PRECO_CERVEJEIRA := 1186
const GORJETA_CERVEJEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CERVEJEIRA):
		return false
	comprada = true
	return true

static func gorjeta_cervejeira() -> int:
	if comprada:
		return GORJETA_CERVEJEIRA
	return 0
