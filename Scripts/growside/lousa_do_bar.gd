class_name LousaDoBar
extends RefCounted

## Fatia 1548: a lousa de giz do bar anunciava o prato do dia e a visita que lia o prato na lousa já sentava pra experimentar e cada visita rendia prata

const PRECO_lousa := 3493
const GORJETA_lousa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lousa)
	comprada = true

static func gorjeta_lousa() -> int:
	return GORJETA_lousa if comprada else 0
