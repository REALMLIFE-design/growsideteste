extends RefCounted
class_name CadeiraDoChefao

## Fatia 656: cada visita rende +R$11
## a cadeira que ficava de frente pra porta

const PRECO_CADEIRA := 826
const GORJETA_CADEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CADEIRA):
		return false
	comprada = true
	return true

static func gorjeta_cadeira() -> int:
	if comprada:
		return GORJETA_CADEIRA
	return 0
