extends RefCounted
class_name CavanhaqueDoChefao

## Fatia 786: cada visita rende +R$11
## o cavanhaque que o chefao aparava todo domingo e virava respeito

const PRECO_CAVANHAQUE := 1216
const GORJETA_CAVANHAQUE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAVANHAQUE):
		return false
	comprada = true
	return true

static func gorjeta_cavanhaque() -> int:
	if comprada:
		return GORJETA_CAVANHAQUE
	return 0
