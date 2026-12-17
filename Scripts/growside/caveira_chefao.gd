extends RefCounted
class_name CaveiraDoChefao

## Fatia 617: a caveira de ouro
## que olha o salao inteiro, comprada
## por R$709: cada visita rende +R$11
## do medo que virou
## respeito.

const PRECO_CAVEIRA := 709
const GORJETA_CAVEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAVEIRA):
		return false
	comprada = true
	return true

static func gorjeta_caveira() -> int:
	if comprada:
		return GORJETA_CAVEIRA
	return 0
