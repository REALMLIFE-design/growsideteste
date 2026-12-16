extends RefCounted
class_name CotufaDoEventos

## Fatia 797: cada visita rende +R$11
## a pipoca da cotufa que o povo petiscava de mão em mão na festa

const PRECO_COTUFA := 1249
const GORJETA_COTUFA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COTUFA):
		return false
	comprada = true
	return true

static func gorjeta_cotufa() -> int:
	if comprada:
		return GORJETA_COTUFA
	return 0
