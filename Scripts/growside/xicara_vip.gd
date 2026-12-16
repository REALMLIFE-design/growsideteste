extends RefCounted
class_name XicaraDoVip

## Fatia 744: cada visita rende +R$11
## a xicara de porcelana que o camarote servia sem pedir

const PRECO_XICARA := 1090
const GORJETA_XICARA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_XICARA):
		return false
	comprada = true
	return true

static func gorjeta_xicara() -> int:
	if comprada:
		return GORJETA_XICARA
	return 0
