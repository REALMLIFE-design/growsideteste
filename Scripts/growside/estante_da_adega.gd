extends RefCounted
class_name EstanteDaAdega

## Fatia 554: a estante de carvalho que areja as
## garrafas na adega, comprada por R$520: cada
## garrafa servida rende +R$11 da gorjeta da
## degustacao no ponto.

const PRECO_ESTANTE := 520
const GORJETA_ESTANTE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTANTE):
		return false
	comprada = true
	return true

static func gorjeta_estante() -> int:
	if comprada:
		return GORJETA_ESTANTE
	return 0
