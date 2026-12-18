class_name CorticaDaGarrafaDaAdega
extends RefCounted

## Fatia 2220: a cortica da garrafa da adega selou o vinho da casa e cada visita rendia prata

const PRECO_CORTICA := 5509
const GORJETA_CORTICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTICA)
	comprada = true

static func gorjeta_cortica() -> int:
	return GORJETA_CORTICA if comprada else 0
