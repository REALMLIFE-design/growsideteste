class_name CaveDoBar
extends RefCounted

## Fatia 1478: a cave embaixo do bar guardava a garrafa rara da casa e a visita que descia a escada da cave voltava com a história da garrafa que ninguém abriu e cada visita rendia prata

const PRECO_cave := 3283
const GORJETA_cave := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cave)
	comprada = true

static func gorjeta_cave() -> int:
	return GORJETA_cave if comprada else 0
