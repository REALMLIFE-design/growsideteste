class_name BalançoDePneuDoQuintal
extends RefCounted

## Fatia 1581: o balanço de pneu do quintal pendurava a diversão da molecada no galho da árvore e a visita que empurrava o balanço ficava pra ver a risada e cada visita rendia prata

const PRECO_pneu := 3592
const GORJETA_pneu := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pneu)
	comprada = true

static func gorjeta_pneu() -> int:
	return GORJETA_pneu if comprada else 0
