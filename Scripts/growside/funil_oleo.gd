extends RefCounted
class_name FunilDoOleo

## Fatia 585: o funil de lata que nao derrama
## uma gota, comprado por R$613: cada revisao
## rende +R$11 do fregues que viu o oleo
## entrar certinho no buraquinho.

const PRECO_FUNIL := 613
const GORJETA_FUNIL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FUNIL):
		return false
	comprada = true
	return true

static func gorjeta_funil() -> int:
	if comprada:
		return GORJETA_FUNIL
	return 0
