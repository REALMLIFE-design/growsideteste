class_name BaudeDaAdega
extends RefCounted

## Fatia 2375: Baude velho no canto da adega e cada visita rendia prata

const PRECO_baude := 5974
const GORJETA_baude := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_baude)
	comprada = true

static func gorjeta_baude() -> int:
	return GORJETA_baude if comprada else 0
