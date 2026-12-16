extends RefCounted
class_name LimoeiroDoQuintal

## Fatia 867: cada visita rende +R$11
## o limoeiro do quintal que abastecia a limonada da tarde inteira

const PRECO_LIMOEIRO := 1459
const GORJETA_LIMOEIRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LIMOEIRO):
		return false
	comprada = true
	return true

static func gorjeta_limoeiro() -> int:
	if comprada:
		return GORJETA_LIMOEIRO
	return 0
