class_name GeloDaRosca
extends RefCounted

## Gelo da Rosca: R$230 na Loja do celular. O gelo que o padeiro
## troca por rosca: cada gelada vendida rende +R$9 de gorjeta
## do padeiro.

const PRECO_GELO := 230
const GORJETA_PADEIRO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GELO):
		return false
	comprada = true
	return true

static func gorjeta() -> int:
	if comprada:
		return GORJETA_PADEIRO
	return 0
