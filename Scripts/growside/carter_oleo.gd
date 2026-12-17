extends RefCounted
class_name CarterDoOleo

## Fatia 741: cada visita rende +R$11
## o carter que segurava o oleo sem vazar na garagem

const PRECO_CARTER := 1081
const GORJETA_CARTER := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTER):
		return false
	comprada = true
	return true

static func gorjeta_carter() -> int:
	if comprada:
		return GORJETA_CARTER
	return 0
