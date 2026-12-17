extends RefCounted
class_name CardapioDaSede

## Fatia 672: cada visita rende +R$11
## o cardapio escrito na porta com giz

const PRECO_CARDAPIO := 874
const GORJETA_CARDAPIO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARDAPIO):
		return false
	comprada = true
	return true

static func gorjeta_cardapio() -> int:
	if comprada:
		return GORJETA_CARDAPIO
	return 0
