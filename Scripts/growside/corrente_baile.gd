extends RefCounted
class_name CorrenteDoBaile

## Fatia 309: a corrente grossa que o Levi pesa no peito antes de
## entrar no baile, comprada no celular por R$240: cada venda aprovada
## no balcão rende a gorjeta dos coro pelo brilho da corrente.

const PRECO_CORRENTE := 240
const GORJETA_POR_VENDA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORRENTE):
		return false
	comprada = true
	return true

static func gorjeta_coro() -> int:
	if comprada:
		return GORJETA_POR_VENDA
	return 0
