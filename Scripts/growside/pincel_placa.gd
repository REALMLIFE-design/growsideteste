extends RefCounted
class_name PincelDaPlaca

## Fatia 649: cada visita rende +R$11
## o pincel que devolvia a cor do letreiro

const PRECO_PINCEL := 805
const GORJETA_PINCEL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PINCEL):
		return false
	comprada = true
	return true

static func gorjeta_pincel() -> int:
	if comprada:
		return GORJETA_PINCEL
	return 0
