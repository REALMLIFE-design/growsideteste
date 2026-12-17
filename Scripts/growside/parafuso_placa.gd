extends RefCounted
class_name ParafusoDaPlaca

## Fatia 701: cada visita rende +R$11
## o parafuso que prendia a placa direitinho no muro

const PRECO_PARAFUSO := 961
const GORJETA_PARAFUSO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PARAFUSO):
		return false
	comprada = true
	return true

static func gorjeta_parafuso() -> int:
	if comprada:
		return GORJETA_PARAFUSO
	return 0
