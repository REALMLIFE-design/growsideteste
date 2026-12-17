extends RefCounted
class_name CavacoDoEventos

## Fatia 824: cada visita rende +R$11
## o cavaquinho desafinado que animava o arrastape de domingo

const PRECO_CAVACO := 1330
const GORJETA_CAVACO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAVACO):
		return false
	comprada = true
	return true

static func gorjeta_cavaco() -> int:
	if comprada:
		return GORJETA_CAVACO
	return 0
