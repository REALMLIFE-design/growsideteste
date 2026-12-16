extends RefCounted
class_name CarteirinhaDoCofre

## Fatia 541: a carteirinha plastificada de sócio do cofre
## que dá direitinho na fila do caixa, comprada por R$481:
## cada saque rende +R$11 da gorjeta do sócio que não
## espera na fila.

const PRECO_CARTEIRINHA := 481
const GORJETA_CARTEIRINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTEIRINHA):
		return false
	comprada = true
	return true

static func gorjeta_carteirinha() -> int:
	if comprada:
		return GORJETA_CARTEIRINHA
	return 0
