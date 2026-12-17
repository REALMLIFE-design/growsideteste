extends RefCounted
class_name BuqueDaColheita

## Fatia 385: o buque amarrado com cipó que o Nino prepara na hora
## da colheita, comprado no celular por R$250: folha verdinha
## amarrada com capricho vende na porta do trailer e rende a
## gorjeta do buque da colheita.

const PRECO_BUQUE := 250
const GORJETA_BUQUE := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BUQUE):
		return false
	comprada = true
	return true

static func buque_vendido() -> int:
	if comprada:
		return GORJETA_BUQUE
	return 0
