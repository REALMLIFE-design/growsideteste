extends RefCounted
class_name DominhoDaFifa

## Fatia 848: cada visita rende +R$11
## o dominho gasto que rolava na mesa do bar enquanto o ponto era marcado

const PRECO_DOMINHO := 1402
const GORJETA_DOMINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DOMINHO):
		return false
	comprada = true
	return true

static func gorjeta_dominho() -> int:
	if comprada:
		return GORJETA_DOMINHO
	return 0
