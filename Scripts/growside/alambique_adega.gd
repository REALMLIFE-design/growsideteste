extends RefCounted
class_name AlambiqueDaAdega

## Fatia 713: cada visita rende +R$11
## o alambique que destilava o que a roda pedia

const PRECO_ALAMBIQUE := 997
const GORJETA_ALAMBIQUE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ALAMBIQUE):
		return false
	comprada = true
	return true

static func gorjeta_alambique() -> int:
	if comprada:
		return GORJETA_ALAMBIQUE
	return 0
