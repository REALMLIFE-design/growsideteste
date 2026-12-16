extends RefCounted
class_name PalmeiraDoPonto

## Fatia 800: cada visita rende +R$11
## a palmeirinha de vaso que dava jeito de litoral na entrada do ponto

const PRECO_PALMEIRA := 1258
const GORJETA_PALMEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PALMEIRA):
		return false
	comprada = true
	return true

static func gorjeta_palmeira() -> int:
	if comprada:
		return GORJETA_PALMEIRA
	return 0
