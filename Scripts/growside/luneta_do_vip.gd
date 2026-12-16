extends RefCounted
class_name LunetaDoVip

## Fatia 888: cada visita rende +R$11
## a luneta de papelao que vigiava a chegada do fregues vip

const PRECO_LUNETA := 1522
const GORJETA_LUNETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUNETA):
		return false
	comprada = true
	return true

static func gorjeta_luneta() -> int:
	if comprada:
		return GORJETA_LUNETA
	return 0
