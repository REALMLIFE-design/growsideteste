extends RefCounted
class_name GalaoDoOleo

## Fatia 464: o galão de plástico reforçado que o menino
## usa pra guardar o óleo da fritura, comprado por R$256:
## cada venda de óleo rende +R$11 da gorjeta do galão cheio.

const PRECO_GALAO := 256
const GORJETA_GALAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GALAO):
		return false
	comprada = true
	return true

static func gorjeta_galao() -> int:
	if comprada:
		return GORJETA_GALAO
	return 0
