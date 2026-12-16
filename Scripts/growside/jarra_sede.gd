extends RefCounted
class_name JarraDaSede

## Fatia 620: a jarra que enche
## os copos da mesa toda, comprada
## por R$718: cada visita rende +R$11
## da agua que nunca
## acaba.

const PRECO_JARRA := 718
const GORJETA_JARRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_JARRA):
		return false
	comprada = true
	return true

static func gorjeta_jarra() -> int:
	if comprada:
		return GORJETA_JARRA
	return 0
