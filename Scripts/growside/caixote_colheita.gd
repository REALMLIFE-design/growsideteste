extends RefCounted
class_name CaixoteDaColheita

## Fatia 358: o caixote de feira que o Levi armou no quintal,
## comprado no celular por R$230: a colheita vem embalada pra
## vizinhança e cada colheita rende o troco da venda extra.

const PRECO_CAIXOTE := 230
const VENDA_POR_COLHEITA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXOTE):
		return false
	comprada = true
	return true

static func venda_extra() -> int:
	if comprada:
		return VENDA_POR_COLHEITA
	return 0
