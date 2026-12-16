extends RefCounted
class_name ToalhaDaSede

## Fatia 659: cada visita rende +R$11
## a toalha que so saia nos dias grandes

const PRECO_TOALHA := 835
const GORJETA_TOALHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOALHA):
		return false
	comprada = true
	return true

static func gorjeta_toalha() -> int:
	if comprada:
		return GORJETA_TOALHA
	return 0
