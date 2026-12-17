extends RefCounted
class_name LorgonDaAdega

## Fatia 818: cada visita rende +R$11
## o lorgon de bico que lia o rotulo gasto da garrafa

const PRECO_LORGON := 1312
const GORJETA_LORGON := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LORGON):
		return false
	comprada = true
	return true

static func gorjeta_lorgon() -> int:
	if comprada:
		return GORJETA_LORGON
	return 0
