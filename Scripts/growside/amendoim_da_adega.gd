extends RefCounted
class_name AmendoimDaAdega

## Fatia 883: cada visita rende +R$11
## o amendoim torrado que ficava escondido no fundo da gaveta da adega

const PRECO_AMENDOIM := 1507
const GORJETA_AMENDOIM := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_AMENDOIM):
		return false
	comprada = true
	return true

static func gorjeta_amendoim() -> int:
	if comprada:
		return GORJETA_AMENDOIM
	return 0
