extends RefCounted
class_name JalapaoDoQuintal

## Fatia 828: cada visita rende +R$11
## o jalapao amarelo que florava no canto do quintal sem ninguem plantar

const PRECO_JALAPAO := 1342
const GORJETA_JALAPAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_JALAPAO):
		return false
	comprada = true
	return true

static func gorjeta_jalapao() -> int:
	if comprada:
		return GORJETA_JALAPAO
	return 0
