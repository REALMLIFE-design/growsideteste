extends RefCounted
class_name EspiralDoZelador

## Fatia 517: a espiral de papel que prende a lista de
## rondas no bolso do zelador, comprado por R$409: cada
## ronda completa com a lista enrolada na espiral rende
## +R$11 da gorjeta do turno anotado até o fim.

const PRECO_ESPIRAL := 409
const GORJETA_ESPIRAL := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_ESPIRAL):
		return false
	comprado = true
	return true

static func gorjeta_espiral() -> int:
	if comprado:
		return GORJETA_ESPIRAL
	return 0
