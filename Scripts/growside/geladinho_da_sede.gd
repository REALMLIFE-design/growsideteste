extends RefCounted
class_name GeladinhoDaSede

## Fatia 829: cada visita rende +R$11
## o geladinho de saquinho que a dona escondia no freezer pra hora da sede

const PRECO_GELADINHO := 1345
const GORJETA_GELADINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GELADINHO):
		return false
	comprada = true
	return true

static func gorjeta_geladinho() -> int:
	if comprada:
		return GORJETA_GELADINHO
	return 0
