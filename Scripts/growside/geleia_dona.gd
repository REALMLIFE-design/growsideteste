extends RefCounted
class_name GeleiaDaDona

## Fatia 392: o pote de geleia da fruta do quintal que o Nino leva
## junto da entrega da Dona Sol, comprado no celular por R$240:
## pote de geleia caseira rende a caixinha da colheita a cada
## entrega.

const PRECO_GELEIA := 240
const CAIXINHA_COLHEITA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GELEIA):
		return false
	comprada = true
	return true

static func caixinha_colheita() -> int:
	if comprada:
		return CAIXINHA_COLHEITA
	return 0
