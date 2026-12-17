extends RefCounted
class_name FunilDeZinco

## Fatia 489: o funil de zinco amassado que evita derramar
## o óleo na troca, comprado por R$325: cada venda de óleo
## com o funil no bico rende +R$10 da troca sem poça.

const PRECO_FUNIL := 325
const GORJETA_FUNIL := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_FUNIL):
		return false
	comprado = true
	return true

static func gorjeta_funil() -> int:
	if comprado:
		return GORJETA_FUNIL
	return 0
