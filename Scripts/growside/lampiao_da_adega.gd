class_name LampiaoDaAdega
extends RefCounted

## Fatia 2180: o lampiao da adega clareava os barris na hora fechada e cada visita rendia prata

const PRECO_LAMPAD := 5389
const GORJETA_LAMPAD := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPAD)
	comprada = true

static func gorjeta_lampad() -> int:
	return GORJETA_LAMPAD if comprada else 0
