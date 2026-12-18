class_name CanecoDaAdega
extends RefCounted

## Fatia 2240: caneco da adega que media a dose da casa e cada visita rendia prata

const PRECO_CANECO := 5569
const GORJETA_CANECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANECO)
	comprada = true

static func gorjeta_caneco() -> int:
	return GORJETA_CANECO if comprada else 0
