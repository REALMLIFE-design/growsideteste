extends RefCounted
class_name ToalhaDaAdega

## Fatia 506: o pano de prato bordado pela vó que cobre
## a panela da adega, comprado por R$376: cada gelada
## servida com o pano na tampa rende +R$11 da gorjeta
## do gosto de coisa guardada com carinho.

const PRECO_TOALHA := 376
const GORJETA_TOALHA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_TOALHA):
		return false
	comprado = true
	return true

static func gorjeta_toalha() -> int:
	if comprado:
		return GORJETA_TOALHA
	return 0
