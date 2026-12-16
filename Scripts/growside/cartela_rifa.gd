extends RefCounted
class_name CartelaDaRifa

## Fatia 642: a cartela que a tia
## guardava dobrada na bolsa, comprada
## por R$784: cada visita rende +R$11
## da marca que nunca
## sai do lapis.

const PRECO_CARTELA := 784
const GORJETA_CARTELA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTELA):
		return false
	comprada = true
	return true

static func gorjeta_cartela() -> int:
	if comprada:
		return GORJETA_CARTELA
	return 0
