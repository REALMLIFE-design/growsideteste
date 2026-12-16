extends RefCounted
class_name GeloDaVovó

## Fatia 440: o gelo caseiro da vó, feito na vasilha da geladeira e
## comprado no celular por R$225: gelada que segura mais tempo no
## calor rende +R$10 de gorjeta do gelo da casa.

const PRECO_GELO := 225
const GORJETA_GELO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GELO):
		return false
	comprada = true
	return true

static func gorjeta_gelo() -> int:
	if comprada:
		return GORJETA_GELO
	return 0
