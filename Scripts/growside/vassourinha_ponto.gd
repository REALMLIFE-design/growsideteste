extends RefCounted
class_name VassourinhaDoPonto

## Fatia 774: cada visita rende +R$11
## a vassourinha que deixava o ponto limpo antes da primeira clientela

const PRECO_VASSOURINHA := 1180
const GORJETA_VASSOURINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VASSOURINHA):
		return false
	comprada = true
	return true

static func gorjeta_vassourinha() -> int:
	if comprada:
		return GORJETA_VASSOURINHA
	return 0
