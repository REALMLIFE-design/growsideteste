extends RefCounted
class_name MateiraDaSede

## Fatia 750: cada visita rende +R$11
## a mateira que mantinha o agua quente pro chimarrao da roda

const PRECO_MATEIRA := 1108
const GORJETA_MATEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MATEIRA):
		return false
	comprada = true
	return true

static func gorjeta_mateira() -> int:
	if comprada:
		return GORJETA_MATEIRA
	return 0
