extends RefCounted
class_name AbsintoDaAdega

## Fatia 804: cada visita rende +R$11
## o absinto verde que o compositor pedia e ninguem entendia

const PRECO_ABSINTO := 1270
const GORJETA_ABSINTO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ABSINTO):
		return false
	comprada = true
	return true

static func gorjeta_absinto() -> int:
	if comprada:
		return GORJETA_ABSINTO
	return 0
