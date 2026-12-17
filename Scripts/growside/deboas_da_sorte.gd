extends RefCounted
class_name DeboasDaSorte

## Fatia 861: cada visita rende +R$11
## o deboas que sorria mesmo quando a sorte atrasava

const PRECO_DEBOAS := 1441
const GORJETA_DEBOAS := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DEBOAS):
		return false
	comprada = true
	return true

static func gorjeta_deboas() -> int:
	if comprada:
		return GORJETA_DEBOAS
	return 0
