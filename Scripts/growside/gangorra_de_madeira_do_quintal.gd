class_name GangorraDeMadeiraDoQuintal
extends RefCounted

## Fatia 2486: A gangorra de madeira do quintal, equilibrada sobre pedra, que range alto e lembra o peso exato de cada crianca que ja sentou.

const PRECO_gangorra := 6307
const GORJETA_gangorra := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gangorra)
	comprada = true

static func gorjeta_gangorra() -> int:
	return GORJETA_gangorra if comprada else 0
