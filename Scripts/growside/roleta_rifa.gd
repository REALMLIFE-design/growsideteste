extends RefCounted
class_name RoletaDaRifa

## Fatia 759: cada visita rende +R$11
## a roleta de madeira que girava no meio da festa e todo mundo aposta

const PRECO_ROLETA := 1135
const GORJETA_ROLETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ROLETA):
		return false
	comprada = true
	return true

static func gorjeta_roleta() -> int:
	if comprada:
		return GORJETA_ROLETA
	return 0
