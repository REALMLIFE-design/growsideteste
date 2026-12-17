extends RefCounted
class_name CanetaDoBoletim

## Fatia 569: a caneta esferográfica azul que
## nunca falha na hora de preencher o boletim,
## comprada por R$565: cada conferência rende
## +R$11 da gorjeta da letra que não precisou
## rabiscar de novo.

const PRECO_CANETA := 565
const GORJETA_CANETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANETA):
		return false
	comprada = true
	return true

static func gorjeta_caneta() -> int:
	if comprada:
		return GORJETA_CANETA
	return 0
