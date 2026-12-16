extends RefCounted
class_name CofrinhoDaRifa

## Fatia 707: cada visita rende +R$11
## o cofrinho que guardava o troco que voltava pro premio

const PRECO_COFRINHO := 979
const GORJETA_COFRINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COFRINHO):
		return false
	comprada = true
	return true

static func gorjeta_cofrinho() -> int:
	if comprada:
		return GORJETA_COFRINHO
	return 0
