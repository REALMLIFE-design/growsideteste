extends RefCounted
class_name ConhaqueDaAdega

## Fatia 778: cada visita rende +R$11
## o conhaque que espantava o frio da madrugada na adega

const PRECO_CONHAQUE := 1192
const GORJETA_CONHAQUE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CONHAQUE):
		return false
	comprada = true
	return true

static func gorjeta_conhaque() -> int:
	if comprada:
		return GORJETA_CONHAQUE
	return 0
