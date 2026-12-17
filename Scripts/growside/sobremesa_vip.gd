extends RefCounted
class_name SobremesaDoVip

## Fatia 692: cada visita rende +R$11
## a sobremesa que vinha de brinde

const PRECO_SOBREMESA := 934
const GORJETA_SOBREMESA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SOBREMESA):
		return false
	comprada = true
	return true

static func gorjeta_sobremesa() -> int:
	if comprada:
		return GORJETA_SOBREMESA
	return 0
