extends RefCounted
class_name BrocaDaPlaca

## Fatia 740: cada visita rende +R$11
## a broca que furava a parede sem rachar o letreiro

const PRECO_BROCA := 1078
const GORJETA_BROCA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BROCA):
		return false
	comprada = true
	return true

static func gorjeta_broca() -> int:
	if comprada:
		return GORJETA_BROCA
	return 0
