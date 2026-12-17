extends RefCounted
class_name QuartinhaDaSede

## Fatia 737: cada visita rende +R$11
## a quartinha que deixava a agua no ponto pro fregues

const PRECO_QUARTINHA := 1069
const GORJETA_QUARTINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_QUARTINHA):
		return false
	comprada = true
	return true

static func gorjeta_quartinha() -> int:
	if comprada:
		return GORJETA_QUARTINHA
	return 0
