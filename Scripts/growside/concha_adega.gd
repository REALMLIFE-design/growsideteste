extends RefCounted
class_name ConchaDaAdega

## Fatia 674: cada visita rende +R$11
## a concha que servia o caldo da madrugada

const PRECO_CONCHA := 880
const GORJETA_CONCHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CONCHA):
		return false
	comprada = true
	return true

static func gorjeta_concha() -> int:
	if comprada:
		return GORJETA_CONCHA
	return 0
