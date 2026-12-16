extends RefCounted
class_name ChaveiroDaSorte

## Fatia 626: o chaveiro que girava
## no dedo, comprado
## por R$736: cada visita rende +R$11
## da chave que nunca
## perde.

const PRECO_CHAVEIRO := 736
const GORJETA_CHAVEIRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHAVEIRO):
		return false
	comprada = true
	return true

static func gorjeta_chaveiro() -> int:
	if comprada:
		return GORJETA_CHAVEIRO
	return 0
