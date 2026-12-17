extends RefCounted
class_name GeloDoVip

## Fatia 653: cada visita rende +R$11
## o gelo que nunca acabava na taça

const PRECO_GELO := 817
const GORJETA_GELO := 11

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
