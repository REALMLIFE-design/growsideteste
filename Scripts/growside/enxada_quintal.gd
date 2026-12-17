extends RefCounted
class_name EnxadaDoQuintal

## Fatia 697: cada visita rende +R$11
## a enxada que abria o cavo da horta

const PRECO_ENXADA := 949
const GORJETA_ENXADA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ENXADA):
		return false
	comprada = true
	return true

static func gorjeta_enxada() -> int:
	if comprada:
		return GORJETA_ENXADA
	return 0
