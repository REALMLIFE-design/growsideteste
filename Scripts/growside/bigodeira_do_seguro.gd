extends RefCounted
class_name BigodeiraDoSeguro

## Fatia 808: cada visita rende +R$11
## a bigodeira que amassou no estacionamento e voltou nova

const PRECO_BIGODEIRA := 1282
const GORJETA_BIGODEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BIGODEIRA):
		return false
	comprada = true
	return true

static func gorjeta_bigodeira() -> int:
	if comprada:
		return GORJETA_BIGODEIRA
	return 0
