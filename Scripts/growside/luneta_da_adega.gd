class_name LunetaDaAdega
extends RefCounted

## Fatia 1705: a luneta da adega vigiava o estoque da prateleira alta do balcão e o fregues que via a luneta da adega girar sabia que chegada bebida nova e cada visita rendia prata

const PRECO_luneta := 3964
const GORJETA_luneta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_luneta)
	comprada = true

static func gorjeta_luneta() -> int:
	return GORJETA_luneta if comprada else 0
