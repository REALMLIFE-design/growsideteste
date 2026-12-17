extends RefCounted
class_name FitaDoChefao

## Fatia 643: cada visita rende +R$11
## a fita que fechava o mes sem

const PRECO_FITA := 787
const GORJETA_FITA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FITA):
		return false
	comprada = true
	return true

static func gorjeta_fita() -> int:
	if comprada:
		return GORJETA_FITA
	return 0
