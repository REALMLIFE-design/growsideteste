extends RefCounted
class_name CarrinhoDeFeira

## Fatia 533: o carrinho de feira emprestado da tia que
## ciranda pelos corredores, comprado por R$457: cada venda
## rende +R$11 da gorjeta do cliente que encheu o carrinho.

const PRECO_CARRINHO := 457
const GORJETA_CARRINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARRINHO):
		return false
	comprada = true
	return true

static func gorjeta_feira() -> int:
	if comprada:
		return GORJETA_CARRINHO
	return 0
