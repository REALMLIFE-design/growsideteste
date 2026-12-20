extends RefCounted
class_name CanecaDoPixote

## Fatia 305: a caneca de chopp rachada que o Levi deixa guardada
## no balcao do Bar do Pixote, comprada no celular por R$210: cada
## oleo vendido no bar deixa +R$5 de gorjeta de rodada.

const PRECO_CANECA := 210
const GORJETA_POR_OLEO := 5

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANECA):
		return false
	comprada = true
	return true

static func gorjeta_bar() -> int:
	if comprada:
		return GORJETA_POR_OLEO
	return 0
