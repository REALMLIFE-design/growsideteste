extends RefCounted
class_name BorraDoOleo

## Fatia 637: a borra que ficava
## no fundo da garrafa, comprada
## por R$769: cada visita rende +R$11
## do motor que fica liso
## como seda.

const PRECO_BORRA := 769
const GORJETA_BORRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BORRA):
		return false
	comprada = true
	return true

static func gorjeta_borra() -> int:
	if comprada:
		return GORJETA_BORRA
	return 0
