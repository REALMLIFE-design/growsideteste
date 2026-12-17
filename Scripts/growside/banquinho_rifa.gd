extends RefCounted
class_name BanquinhoDaRifa

## Fatia 681: cada visita rende +R$11
## o banquinho onde a tia vendia o bilhete

const PRECO_BANQUINHO := 901
const GORJETA_BANQUINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANQUINHO):
		return false
	comprada = true
	return true

static func gorjeta_banquinho() -> int:
	if comprada:
		return GORJETA_BANQUINHO
	return 0
