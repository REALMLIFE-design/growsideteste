extends RefCounted
class_name CochoDaAdega

## Fatia 765: cada visita rende +R$11
## o cocho de barro onde a cerveja gelava e a roda ficava ate tarde

const PRECO_COCHO := 1153
const GORJETA_COCHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COCHO):
		return false
	comprada = true
	return true

static func gorjeta_cocho() -> int:
	if comprada:
		return GORJETA_COCHO
	return 0
