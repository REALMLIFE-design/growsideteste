extends RefCounted
class_name JericocaDoSeguro

## Fatia 821: cada visita rende +R$11
## a jericoca esquecida no porta-luas do seguro

const PRECO_JERICOCA := 1321
const GORJETA_JERICOCA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_JERICOCA):
		return false
	comprada = true
	return true

static func gorjeta_jericoca() -> int:
	if comprada:
		return GORJETA_JERICOCA
	return 0
