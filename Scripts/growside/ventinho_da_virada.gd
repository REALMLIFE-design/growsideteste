extends RefCounted
class_name VentinhoDaVirada

## Fatia 501: a serpentina de papel crepom que tremula na
## virada da temporada, comprada por R$361: cada virada
## com a fita rodando no vento rende +R$11 da festa da
## vizinhança que já tira foto da porta enfeitada.

const PRECO_VENTINHO := 361
const GORJETA_VENTINHO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_VENTINHO):
		return false
	comprado = true
	return true

static func gorjeta_ventinho() -> int:
	if comprado:
		return GORJETA_VENTINHO
	return 0
