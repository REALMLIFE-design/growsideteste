extends RefCounted
class_name TacaDaAdega

## Fatia 570: a taça de cristal lapidado da
## adega, comprada por R$568: cada degustação
## rende +R$11 da gorjeta do freguês que recebeu
## a dose servida sem derramar uma gota.

const PRECO_TACA := 568
const GORJETA_TACA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TACA):
		return false
	comprada = true
	return true

static func gorjeta_taca() -> int:
	if comprada:
		return GORJETA_TACA
	return 0
