extends RefCounted
class_name DiarioDoBoletim

## Fatia 843: cada visita rende +R$11
## o diario de classe que a mae assinava sem nem olhar a nota vermelha

const PRECO_DIARIO := 1387
const GORJETA_DIARIO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DIARIO):
		return false
	comprada = true
	return true

static func gorjeta_diario() -> int:
	if comprada:
		return GORJETA_DIARIO
	return 0
