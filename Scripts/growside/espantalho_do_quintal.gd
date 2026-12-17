extends RefCounted
class_name EspantalhoDoQuintal

## Fatia 564: o espantalho de camisa velha que
## guarda a colheita do quintal, comprado por
## R$550: cada colheita rende +R$11 da gorjeta
## do passarinho que respeita a horta.

const PRECO_ESPANTALHO := 550
const GORJETA_ESPANTALHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPANTALHO):
		return false
	comprada = true
	return true

static func gorjeta_espantalho() -> int:
	if comprada:
		return GORJETA_ESPANTALHO
	return 0
