class_name BandejaDeLanchesDoBar
extends RefCounted

## Fatia 2178: a bandeja de lanches do bar saia quente pro balcao e cada visita rendia prata

const PRECO_BANDLANCHES := 5383
const GORJETA_BANDLANCHES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDLANCHES)
	comprada = true

static func gorjeta_bandlanches() -> int:
	return GORJETA_BANDLANCHES if comprada else 0
