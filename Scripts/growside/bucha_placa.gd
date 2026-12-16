extends RefCounted
class_name BuchaDaPlaca

## Fatia 753: cada visita rende +R$11
## a bucha que segurava o parafuso e a placa no lugar

const PRECO_BUCHA := 1117
const GORJETA_BUCHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BUCHA):
		return false
	comprada = true
	return true

static func gorjeta_bucha() -> int:
	if comprada:
		return GORJETA_BUCHA
	return 0
