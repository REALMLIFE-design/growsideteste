extends RefCounted
class_name CardápioDoBar

## Fatia 441: o cardápio plastificado na ponta do balcão, comprado
## no celular por R$232: freguês que escolhe sozinho sem prender
## o Levi rende +R$9 de gorjeta do pedido rápido.

const PRECO_CARDAPIO := 232
const GORJETA_CARDAPIO := 9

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
