extends RefCounted
class_name MocaoDoChefao

## Fatia 891: cada visita rende +R$11
## a mocao de respeito que acalmava o chefao antes da mesa cheia

const PRECO_MOCAO := 1531
const GORJETA_MOCAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MOCAO):
		return false
	comprada = true
	return true

static func gorjeta_mocao() -> int:
	if comprada:
		return GORJETA_MOCAO
	return 0
