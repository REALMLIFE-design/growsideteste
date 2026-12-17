extends RefCounted
class_name CharutinhoDoChefao

## Fatia 865: cada visita rende +R$11
## o charutinho que o chefao enrolava enquanto contava o caixa

const PRECO_CHARUTINHO := 1453
const GORJETA_CHARUTINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHARUTINHO):
		return false
	comprada = true
	return true

static func gorjeta_charutinho() -> int:
	if comprada:
		return GORJETA_CHARUTINHO
	return 0
