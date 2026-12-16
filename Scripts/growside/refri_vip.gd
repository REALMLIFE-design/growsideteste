extends RefCounted
class_name RefriDoVip

## Fatia 640: o refri que era
## gelado de portao, comprado
## por R$778: cada visita rende +R$11
## do copo que suava
## na mesa do VIP.

const PRECO_REFRI := 778
const GORJETA_REFRI := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_REFRI):
		return false
	comprada = true
	return true

static func gorjeta_refri() -> int:
	if comprada:
		return GORJETA_REFRI
	return 0
