extends RefCounted
class_name LancheiraDoBoletim

## Fatia 647: cada visita rende +R$11
## a lancheira que voltava vazia todo dia

const PRECO_LANCHEIRA := 799
const GORJETA_LANCHEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LANCHEIRA):
		return false
	comprada = true
	return true

static func gorjeta_lancheira() -> int:
	if comprada:
		return GORJETA_LANCHEIRA
	return 0
