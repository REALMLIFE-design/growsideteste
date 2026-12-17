extends RefCounted
class_name BalancaDigitalDoMercado

## Fatia 546: a balança digital que fala o peso
## alto e claro no mercado, comprada por R$496:
## cada compra rende +R$11 da gorjeta do cliente
## que confia no número iluminado.

const PRECO_BALANCA_DIGITAL := 496
const GORJETA_BALANCA_DIGITAL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALANCA_DIGITAL):
		return false
	comprada = true
	return true

static func gorjeta_balanca_digital() -> int:
	if comprada:
		return GORJETA_BALANCA_DIGITAL
	return 0
