extends RefCounted
class_name CovoDoQuintal

## Fatia 710: cada visita rende +R$11
## o covo rende o caranguejo que entrava sem pedir licenca

const PRECO_COVO := 988
const GORJETA_COVO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COVO):
		return false
	comprada = true
	return true

static func gorjeta_covo() -> int:
	if comprada:
		return GORJETA_COVO
	return 0
