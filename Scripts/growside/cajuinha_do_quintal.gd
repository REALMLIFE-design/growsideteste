extends RefCounted
class_name CajuinhaDoQuintal

## Fatia 880: cada visita rende +R$11
## a cajuinha que caía do pé no canto do quintal

const PRECO_CAJUINHA := 1498
const GORJETA_CAJUINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAJUINHA):
		return false
	comprada = true
	return true

static func gorjeta_cajuinha() -> int:
	if comprada:
		return GORJETA_CAJUINHA
	return 0
