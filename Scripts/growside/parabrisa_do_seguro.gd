extends RefCounted
class_name ParabrisaDoSeguro

## Fatia 794: cada visita rende +R$11
## o parabrisa novo que o seguro cobriu sem chororô

const PRECO_PARABRISA := 1240
const GORJETA_PARABRISA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PARABRISA):
		return false
	comprada = true
	return true

static func gorjeta_parabrisa() -> int:
	if comprada:
		return GORJETA_PARABRISA
	return 0
