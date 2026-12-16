extends RefCounted
class_name ChapeuDoChefao

## Fatia 630: o chapeu que vinha
## junto do fraque, comprado
## por R$748: cada visita rende +R$11
## da entrada que fazia a mesa
## calar.

const PRECO_CHAPEU := 748
const GORJETA_CHAPEU := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHAPEU):
		return false
	comprada = true
	return true

static func gorjeta_chapeu() -> int:
	if comprada:
		return GORJETA_CHAPEU
	return 0
