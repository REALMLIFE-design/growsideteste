extends RefCounted
class_name AdubinhoDoQuintal

## Fatia 788: cada visita rende +R$11
## o adubinho que fazia a horta render o dobro na temporada

const PRECO_ADUBINHO := 1222
const GORJETA_ADUBINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ADUBINHO):
		return false
	comprada = true
	return true

static func gorjeta_adubinho() -> int:
	if comprada:
		return GORJETA_ADUBINHO
	return 0
