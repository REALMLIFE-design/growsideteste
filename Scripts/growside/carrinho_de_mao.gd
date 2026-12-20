extends RefCounted
class_name CarrinhoDeMao

## Fatia 316: o carrinho de mao enferrujado que o Levi empurra pelo
## quintal, comprado no celular por R$260: cada colheita rende a
## gorjeta da vizinhanca pelo capricho do carrinho.

const PRECO_CARRINHO := 260
const GORJETA_POR_COLHEITA := 14

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARRINHO):
		return false
	comprada = true
	return true

static func gorjeta_vizinhanca() -> int:
	if comprada:
		return GORJETA_POR_COLHEITA
	return 0
