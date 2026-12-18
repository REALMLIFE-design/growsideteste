class_name CordaDePresuntoDaAdega
extends RefCounted

## Fatia 2160: a corda de presunto da adega pendurava a peça no teto de sempre e cada visita rendia prata

const PRECO_CORDAPRESU := 5329
const GORJETA_CORDAPRESU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDAPRESU)
	comprada = true

static func gorjeta_cordapresu() -> int:
	return GORJETA_CORDAPRESU if comprada else 0
