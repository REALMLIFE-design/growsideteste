extends RefCounted
class_name CordaoDoVip

## Fatia 614: o cordao de ouro que abre
## a porta da sala fechada, comprado
## por R$700: cada visita rende +R$11
## do prestigio que pesa
## no pescoco.

const PRECOCORDAO := 700
const GORJETA_CORDAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECOCORDAO):
		return false
	comprada = true
	return true

static func gorjeta_cordao() -> int:
	if comprada:
		return GORJETA_CORDAO
	return 0
