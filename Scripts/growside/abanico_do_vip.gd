extends RefCounted
class_name AbanicoDoVip

## Fatia 836: cada visita rende +R$11
## o abanico de palha que o vip da cadeira boa abanava enquanto o vento não vinha

const PRECO_ABANICO := 1366
const GORJETA_ABANICO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ABANICO):
		return false
	comprada = true
	return true

static func gorjeta_abanico() -> int:
	if comprada:
		return GORJETA_ABANICO
	return 0
