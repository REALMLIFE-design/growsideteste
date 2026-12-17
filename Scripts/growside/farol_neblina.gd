extends RefCounted
class_name FarolDeNeblina

## Fatia 468: o farol amarelado de neblina que o taxista
## deixa aceso de madrugada, comprado por R$276: cada
## corrida com o farol aceso rende +R$11 da viagem clara.

const PRECO_FAROL := 276
const GORJETA_FAROL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FAROL):
		return false
	comprada = true
	return true

static func gorjeta_farol() -> int:
	if comprada:
		return GORJETA_FAROL
	return 0
