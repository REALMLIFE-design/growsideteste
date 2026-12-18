class_name GangorraDoQuintal
extends RefCounted

## Fatia 1576: a gangorra de tábuas do quintal equilibrava a brincadeira da molecada e a visita que subia na gangorra voltava com a risada da tarde e cada visita rendia prata

const PRECO_gangorra := 3577
const GORJETA_gangorra := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gangorra)
	comprada = true

static func gorjeta_gangorra() -> int:
	return GORJETA_gangorra if comprada else 0
