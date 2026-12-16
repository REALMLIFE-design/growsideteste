extends RefCounted
class_name LuminosoDoPonto

## Fatia 592: o letreiro luminoso que pisca
## na cor da banca, comprado por R$634:
## cada visita rende +R$11 do fregues
## que viu a luz aceso da esquina.

const PRECO_LUMINOSO := 634
const GORJETA_LUMINOSO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUMINOSO):
		return false
	comprada = true
	return true

static func gorjeta_luminoso() -> int:
	if comprada:
		return GORJETA_LUMINOSO
	return 0
