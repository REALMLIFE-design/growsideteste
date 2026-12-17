extends RefCounted
class_name TapetinhoDoPonto

## Fatia 814: cada visita rende +R$11
## o tapetinho de capim que recebia na entrada do ponto

const PRECO_TAPETINHO := 1300
const GORJETA_TAPETINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAPETINHO):
		return false
	comprada = true
	return true

static func gorjeta_tapetinho() -> int:
	if comprada:
		return GORJETA_TAPETINHO
	return 0
