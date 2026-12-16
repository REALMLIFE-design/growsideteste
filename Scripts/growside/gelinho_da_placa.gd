extends RefCounted
class_name GelinhoDaPlaca

## Fatia 871: cada visita rende +R$11
## o gelinho que derretia em cima da placa enquanto ninguem atualizava o preço

const PRECO_GELINHO := 1471
const GORJETA_GELINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GELINHO):
		return false
	comprada = true
	return true

static func gorjeta_gelinho() -> int:
	if comprada:
		return GORJETA_GELINHO
	return 0
