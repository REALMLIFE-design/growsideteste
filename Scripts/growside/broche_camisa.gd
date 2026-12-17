extends RefCounted
class_name BrocheDaCamisa

## Fatia 455: o broche de estrelinha afiado na lapela da camisa,
## comprado no celular por R$238: comprador que elogia o brilho da
## lapela rende +R$10 de gorjeta do lampejo do baile.

const PRECO_BROCHE := 238
const GORJETA_BROCHE := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BROCHE):
		return false
	comprada = true
	return true

static func gorjeta_broche() -> int:
	if comprada:
		return GORJETA_BROCHE
	return 0
