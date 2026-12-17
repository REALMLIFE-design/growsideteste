extends RefCounted
class_name MangueiraDoQuintal

## Fatia 645: cada visita rende +R$11
## a mangueira que molhava o calor inteiro

const PRECO_MANGUEIRA := 793
const GORJETA_MANGUEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MANGUEIRA):
		return false
	comprada = true
	return true

static func gorjeta_mangueira() -> int:
	if comprada:
		return GORJETA_MANGUEIRA
	return 0
