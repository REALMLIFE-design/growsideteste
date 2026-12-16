extends RefCounted
class_name GuaranaDoVip

## Fatia 823: cada visita rende +R$11
## o guaraninha gelado que so o vip da cadeira boa recebia

const PRECO_GUARANA := 1327
const GORJETA_GUARANA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARANA):
		return false
	comprada = true
	return true

static func gorjeta_guarana() -> int:
	if comprada:
		return GORJETA_GUARANA
	return 0
