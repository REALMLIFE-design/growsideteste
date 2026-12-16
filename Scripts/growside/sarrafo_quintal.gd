extends RefCounted
class_name SarrafoDoQuintal

## Fatia 775: cada visita rende +R$11
## o sarrafo que cercou a horta e protegeu a mudinha do vento

const PRECO_SARRAFO := 1183
const GORJETA_SARRAFO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SARRAFO):
		return false
	comprada = true
	return true

static func gorjeta_sarrafo() -> int:
	if comprada:
		return GORJETA_SARRAFO
	return 0
