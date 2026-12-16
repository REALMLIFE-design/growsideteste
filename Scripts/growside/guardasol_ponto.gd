extends RefCounted
class_name GuardaSolDoPonto

## Fatia 709: cada visita rende +R$11
## o guarda-sol que segurou o sol da tarde inteira

const PRECO_GUARDASOL := 985
const GORJETA_GUARDASOL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARDASOL):
		return false
	comprada = true
	return true

static func gorjeta_guardasol() -> int:
	if comprada:
		return GORJETA_GUARDASOL
	return 0
