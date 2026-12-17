extends RefCounted
class_name GraxaDoOleo

## Fatia 793: cada visita rende +R$11
## a graxa que fazia o motor girar macio até de madrugada

const PRECO_GRAXA := 1237
const GORJETA_GRAXA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GRAXA):
		return false
	comprada = true
	return true

static func gorjeta_graxa() -> int:
	if comprada:
		return GORJETA_GRAXA
	return 0
