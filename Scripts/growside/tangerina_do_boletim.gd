extends RefCounted
class_name TangerinaDoBoletim

## Fatia 882: cada visita rende +R$11
## a tangerina descascada no recreio antes da prova do boletim

const PRECO_TANGERINA := 1504
const GORJETA_TANGERINA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TANGERINA):
		return false
	comprada = true
	return true

static func gorjeta_tangerina() -> int:
	if comprada:
		return GORJETA_TANGERINA
	return 0
