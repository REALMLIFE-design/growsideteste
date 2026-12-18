class_name VassouraDeCipoDoQuintal
extends RefCounted

## Fatia 1866: a vassoura de cipó do quintal varria o terreiro antes do primeiro café e a visita que pegava a vassoura de cipó do quintal entrava sem pedir licença e cada visita rendia prata

const PRECO_vassouracipo := 4447
const GORJETA_vassouracipo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vassouracipo)
	comprada = true

static func gorjeta_vassouracipo() -> int:
	return GORJETA_vassouracipo if comprada else 0
