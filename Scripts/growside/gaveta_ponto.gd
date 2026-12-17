extends RefCounted
class_name GavetaDoPonto

## Fatia 683: cada visita rende +R$11
## a gaveta que guardava o troco da feira

const PRECO_GAVETA := 907
const GORJETA_GAVETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAVETA):
		return false
	comprada = true
	return true

static func gorjeta_gaveta() -> int:
	if comprada:
		return GORJETA_GAVETA
	return 0
