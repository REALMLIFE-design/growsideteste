class_name CacimbaDoQuintal
extends RefCounted

## Fatia 1751: a cacimba do quintal guardava a água fresca do fundo do terreiro e a visita que tirava da cacimba do quintal levava o copo gelado de brinde e cada visita rendia prata

const PRECO_cacimba := 4102
const GORJETA_cacimba := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cacimba)
	comprada = true

static func gorjeta_cacimba() -> int:
	return GORJETA_cacimba if comprada else 0
