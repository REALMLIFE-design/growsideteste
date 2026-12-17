extends RefCounted
class_name CopoDaSede

## Fatia 646: cada visita rende +R$11
## o copo que ninguem deixava pela metade

const PRECO_COPO := 796
const GORJETA_COPO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COPO):
		return false
	comprada = true
	return true

static func gorjeta_copo() -> int:
	if comprada:
		return GORJETA_COPO
	return 0
