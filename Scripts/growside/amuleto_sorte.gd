extends RefCounted
class_name AmuletoDoSorte

## Fatia 613: o amuleto de osso que a avo
## benz nos dias de feira, comprado
## por R$697: cada visita rende +R$11
## da protecao que fica
## na carteira.

const PRECO_AMULETO := 697
const GORJETA_AMULETO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_AMULETO):
		return false
	comprada = true
	return true

static func gorjeta_amuleto() -> int:
	if comprada:
		return GORJETA_AMULETO
	return 0
