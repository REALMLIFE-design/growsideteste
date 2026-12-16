extends RefCounted
class_name CipoDoQuintal

## Fatia 801: cada visita rende +R$11
## o cipo que subiu no sarrafo e deu sombra de graça pro quintal

const PRECO_CIPO := 1261
const GORJETA_CIPO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CIPO):
		return false
	comprada = true
	return true

static func gorjeta_cipo() -> int:
	if comprada:
		return GORJETA_CIPO
	return 0
