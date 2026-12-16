extends RefCounted
class_name LetrinhaDaPlaca

## Fatia 845: cada visita rende +R$11
## a letrinha que o pintor caprichava no canto da placa pra ninguem dizer que foi pressa

const PRECO_LETRINHA := 1393
const GORJETA_LETRINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LETRINHA):
		return false
	comprada = true
	return true

static func gorjeta_letrinha() -> int:
	if comprada:
		return GORJETA_LETRINHA
	return 0
