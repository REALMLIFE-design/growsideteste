extends RefCounted
class_name LampadaDaPlaca

## Fatia 555: a lampada que acende a placa na
## esquina a noite toda, comprada por R$523: cada
## placa pintada rende +R$11 da gorjeta do recado
## que da pra ler ate de busao.

const PRECO_LAMPADA := 523
const GORJETA_LAMPADA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LAMPADA):
		return false
	comprada = true
	return true

static func gorjeta_lampada() -> int:
	if comprada:
		return GORJETA_LAMPADA
	return 0
