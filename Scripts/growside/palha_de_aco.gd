extends RefCounted
class_name PalhaDeAco

## Fatia 498: a palha de aco que dá o lustre final da
## faxina, comprada por R$352: cada faxina aprovada com o
## ferro polido até espelhar rende +R$11 da dona do punto
## que passa a mão no piso e não acredita.

const PRECO_PALHA := 352
const GORJETA_PALHA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PALHA):
		return false
	comprado = true
	return true

static func gorjeta_palha() -> int:
	if comprado:
		return GORJETA_PALHA
	return 0
