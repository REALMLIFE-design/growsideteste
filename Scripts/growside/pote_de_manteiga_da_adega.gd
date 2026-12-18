class_name PoteDeManteigaDaAdega
extends RefCounted

## Fatia 2260: pote de manteiga da tia que virou reliquia e cada visita rendia prata

const PRECO_POTEMANT := 5629
const GORJETA_POTEMANT := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POTEMANT)
	comprada = true

static func gorjeta_potemant() -> int:
	return GORJETA_POTEMANT if comprada else 0
